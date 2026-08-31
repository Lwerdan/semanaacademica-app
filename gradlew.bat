package com.exemplo.projetointegrador

import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.CheckCircle
import androidx.compose.material.icons.filled.Person
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun FormularioMvpScreen(
    modifier: Modifier = Modifier
) {
    var nomeInput by rememberSaveable { mutableStateOf("") }
    var descricaoInput by rememberSaveable { mutableStateOf("") }
    var mensagemConfirmacao by rememberSaveable { mutableStateOf("") }

    Scaffold(
        topBar = {
            TopAppBar(
                title = { Text("Registro do MVP - Projeto Integrador") },
                colors = TopAppBarDefaults.topAppBarColors(
                    containerColor = MaterialTheme.colorScheme.primaryContainer,
                    titleContentColor = MaterialTheme.colorScheme.onPrimaryContainer
                )
            )
        },
        modifier = modifier.fillMaxSize()
    ) { innerPadding ->
        FormularioMvpContent(
            nome = nomeInput,
            onNomeChange = { nomeInput = it },
            descricao = descricaoInput,
            onDescricaoChange = { descricaoInput = it },
            mensagemConfirmacao = mensagemConfirmacao,
            onSubmit = {
                if (nomeInput.isNotBlank() && descricaoInput.isNotBlank()) {
                    mensagemConfirmacao = "Registro de '$nomeInput' salvo com sucesso!"
                } else {
                    mensagemConfirmacao = "Por favor, preencha todos os campos."
                }
            },
            modifier = Modifier
                .padding(innerPadding)
                .fillMaxSize()
        )
    }
}

@Composable
fun FormularioMvpContent(
    nome: String,
    onNomeChange: (String) -> Unit,
    descricao: String,
    onDescricaoChange: (String) -> Unit,
    mensagemConfirmacao: String,
    onSubmit: () -> Unit,
    modifier: Modifier = Modifier
) {
    Column(
        modifier = modifier
            .padding(16.dp)
            .verticalScroll(rememberScrollState()),
        verticalArrangement = Arrangement.spacedBy(16.dp),
        horizontalAlignment = Alignment.CenterHorizontally
    ) {
        Text(
            text = "Cadastro de Novo Item",
            style = MaterialTheme.typography.headlineSmall
        )

        OutlinedTextField(
            value = nome,
            onValueChange = onNomeChange,
            label = { Text("Nome / Título") },
            leadingIcon = { Icon(Icons.Default.Person, contentDescription = null) },
            singleLine = true,
            modifier = Modifier.fillMaxWidth()
        )

        OutlinedTextField(
            value = descricao,
            onValueChange = onDescricaoChange,
            label = { Text("Descrição detalhada") },
            modifier = Modifier.fillMaxWidth(),
            minLines = 3
        )

        Button(
            onClick = onSubmit,
            modifier = Modifier
                .fillMaxWidth()
                .height(50.dp)
        ) {
            Text("Salvar Informação")
        }

        if (mensagemConfirmacao.isNotEmpty()) {
            Card(
                colors = CardDefaults.cardColors(
                    containerColor = MaterialTheme.colorScheme.secondaryContainer
                ),
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(top = 8.dp)
            ) {
                Row(
                    modifier = Modifier.padding(16.dp),
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    Icon(
                        imageVector = Icons.Default.CheckCircle,
                        contentDescription = "Sucesso",
                        tint = MaterialTheme.colorScheme.primary
                    )
                    Text(
                        text = mensagemConfirmacao,
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSecondaryContainer
                    )
                }
            }
        }
    }
}
