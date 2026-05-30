import React, { useState } from 'react';
import { Alert, Button, StyleSheet, Text, TextInput, View } from 'react-native';
import AsyncStorage from '@react-native-async-storage/async-storage';
import api from '../services/api';

export default function LoginScreen({ navigation }) {
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');

  async function handleLogin() {
    try {
      const response = await api.post('/auth/login', { email, password });

      // Salva o token para autenticar as próximas requisições.
      await AsyncStorage.setItem('@checkpoint_token', response.data.token);
      await AsyncStorage.setItem('@checkpoint_user', JSON.stringify(response.data.user));

      navigation.replace('Reminders');
    } catch (error) {
      Alert.alert('Erro', 'Não foi possível fazer login. Confira seus dados.');
    }
  }

  return (
    <View style={styles.container}>
      <Text style={styles.title}>App de Lembretes</Text>
      <Text style={styles.subtitle}>Entre para gerenciar seus lembretes</Text>

      <TextInput
        style={styles.input}
        placeholder="Email"
        keyboardType="email-address"
        autoCapitalize="none"
        value={email}
        onChangeText={setEmail}
      />

      <TextInput
        style={styles.input}
        placeholder="Senha"
        secureTextEntry
        value={password}
        onChangeText={setPassword}
      />

      <Button title="Entrar" onPress={handleLogin} />

      <View style={styles.space} />

      <Button title="Criar conta" onPress={() => navigation.navigate('Register')} />
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, padding: 24, justifyContent: 'center', backgroundColor: '#f5f5f5' },
  title: { fontSize: 28, fontWeight: 'bold', textAlign: 'center', marginBottom: 8 },
  subtitle: { fontSize: 16, textAlign: 'center', marginBottom: 24, color: '#555' },
  input: { backgroundColor: '#fff', borderWidth: 1, borderColor: '#ddd', borderRadius: 8, padding: 12, marginBottom: 12 },
  space: { height: 12 },
});
