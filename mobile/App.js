import React, { useEffect, useState } from 'react';
import { NavigationContainer } from '@react-navigation/native';
import { createNativeStackNavigator } from '@react-navigation/native-stack';
import AsyncStorage from '@react-native-async-storage/async-storage';

import LoginScreen from './src/screens/LoginScreen';
import RegisterScreen from './src/screens/RegisterScreen';
import RemindersScreen from './src/screens/RemindersScreen';

const Stack = createNativeStackNavigator();

export default function App() {
  const [initialRoute, setInitialRoute] = useState('Login');
  const [loading, setLoading] = useState(true);

  // Verifica se já existe token salvo no aparelho.
  // Se existir, o usuário entra direto na tela de lembretes.
  useEffect(() => {
    async function loadToken() {
      const token = await AsyncStorage.getItem('@checkpoint_token');
      setInitialRoute(token ? 'Reminders' : 'Login');
      setLoading(false);
    }

    loadToken();
  }, []);

  if (loading) {
    return null;
  }

  return (
    <NavigationContainer>
      <Stack.Navigator initialRouteName={initialRoute}>
        <Stack.Screen name="Login" component={LoginScreen} options={{ title: 'Entrar' }} />
        <Stack.Screen name="Register" component={RegisterScreen} options={{ title: 'Cadastro' }} />
        <Stack.Screen name="Reminders" component={RemindersScreen} options={{ title: 'Meus Lembretes', headerBackVisible: false }} />
      </Stack.Navigator>
    </NavigationContainer>
  );
}
