import React, { useCallback, useState } from 'react';
import { Alert, Button, FlatList, StyleSheet, Text, TextInput, TouchableOpacity, View } from 'react-native';
import { useFocusEffect } from '@react-navigation/native';
import AsyncStorage from '@react-native-async-storage/async-storage';
import api from '../services/api';

export default function RemindersScreen({ navigation }) {
  const [reminders, setReminders] = useState([]);
  const [editingId, setEditingId] = useState(null);
  const [title, setTitle] = useState('');
  const [description, setDescription] = useState('');
  const [remindAt, setRemindAt] = useState('');

  async function getAuthConfig() {
    const token = await AsyncStorage.getItem('@checkpoint_token');
    return { headers: { Authorization: `Bearer ${token}` } };
  }

  async function loadReminders() {
    try {
      const config = await getAuthConfig();
      const response = await api.get('/reminders', config);
      setReminders(response.data);
    } catch (error) {
      Alert.alert('Erro', 'Não foi possível carregar os lembretes.');
    }
  }

  useFocusEffect(
    useCallback(() => {
      loadReminders();
    }, [])
  );

  async function handleSave() {
    if (!title.trim()) {
      Alert.alert('Atenção', 'Informe o título do lembrete.');
      return;
    }

    try {
      const config = await getAuthConfig();
      const data = { title, description, remind_at: remindAt, completed: false };

      if (editingId) {
        await api.put(`/reminders/${editingId}`, data, config);
      } else {
        await api.post('/reminders', data, config);
      }

      clearForm();
      loadReminders();
    } catch (error) {
      Alert.alert('Erro', 'Não foi possível salvar o lembrete.');
    }
  }

  function handleEdit(reminder) {
    setEditingId(reminder.id);
    setTitle(reminder.title);
    setDescription(reminder.description || '');
    setRemindAt(reminder.remind_at || '');
  }

  async function handleToggleCompleted(reminder) {
    try {
      const config = await getAuthConfig();
      await api.put(
        `/reminders/${reminder.id}`,
        {
          title: reminder.title,
          description: reminder.description,
          remind_at: reminder.remind_at,
          completed: !reminder.completed,
        },
        config
      );
      loadReminders();
    } catch (error) {
      Alert.alert('Erro', 'Não foi possível atualizar o status.');
    }
  }

  async function handleDelete(id) {
    try {
      const config = await getAuthConfig();
      await api.delete(`/reminders/${id}`, config);
      loadReminders();
    } catch (error) {
      Alert.alert('Erro', 'Não foi possível excluir o lembrete.');
    }
  }

  async function handleLogout() {
    await AsyncStorage.removeItem('@checkpoint_token');
    await AsyncStorage.removeItem('@checkpoint_user');
    navigation.replace('Login');
  }

  function clearForm() {
    setEditingId(null);
    setTitle('');
    setDescription('');
    setRemindAt('');
  }

  return (
    <View style={styles.container}>
      <Text style={styles.title}>Meus Lembretes</Text>

      <TextInput style={styles.input} placeholder="Título" value={title} onChangeText={setTitle} />
      <TextInput style={styles.input} placeholder="Descrição" value={description} onChangeText={setDescription} />
      <TextInput style={styles.input} placeholder="Data/Hora. Ex: 30/05/2026 14:00" value={remindAt} onChangeText={setRemindAt} />

      <Button title={editingId ? 'Atualizar lembrete' : 'Adicionar lembrete'} onPress={handleSave} />
      {editingId ? <Button title="Cancelar edição" onPress={clearForm} /> : null}

      <FlatList
        data={reminders}
        keyExtractor={(item) => String(item.id)}
        contentContainerStyle={styles.list}
        renderItem={({ item }) => (
          <View style={styles.card}>
            <TouchableOpacity onPress={() => handleToggleCompleted(item)}>
              <Text style={[styles.cardTitle, item.completed ? styles.completed : null]}>
                {item.completed ? '✓ ' : ''}{item.title}
              </Text>
            </TouchableOpacity>
            <Text>{item.description}</Text>
            <Text style={styles.date}>{item.remind_at}</Text>

            <View style={styles.row}>
              <Button title="Editar" onPress={() => handleEdit(item)} />
              <Button title="Excluir" onPress={() => handleDelete(item.id)} />
            </View>
          </View>
        )}
      />

      <Button title="Sair" onPress={handleLogout} />
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, padding: 16, backgroundColor: '#f5f5f5' },
  title: { fontSize: 26, fontWeight: 'bold', marginBottom: 12, textAlign: 'center' },
  input: { backgroundColor: '#fff', borderWidth: 1, borderColor: '#ddd', borderRadius: 8, padding: 10, marginBottom: 8 },
  list: { paddingVertical: 12 },
  card: { backgroundColor: '#fff', padding: 12, borderRadius: 8, marginBottom: 10, borderWidth: 1, borderColor: '#ddd' },
  cardTitle: { fontSize: 18, fontWeight: 'bold' },
  completed: { textDecorationLine: 'line-through', color: '#777' },
  date: { marginTop: 4, color: '#555' },
  row: { flexDirection: 'row', justifyContent: 'space-between', marginTop: 8 },
});
