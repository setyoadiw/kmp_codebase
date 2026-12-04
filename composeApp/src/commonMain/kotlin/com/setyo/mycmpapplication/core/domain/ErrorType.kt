package com.setyo.mycmpapplication.core.domain

import my_cmp_application.composeapp.generated.resources.Res
import my_cmp_application.composeapp.generated.resources.*
import org.jetbrains.compose.resources.getString

sealed interface ErrorType {

    data class Local(
        val errorCode: String? = null,
        val errorMessage: String? = null
    ) : ErrorType

    enum class Remote : ErrorType{
        REQUEST_TIMEOUT,
        TOO_MANY_REQUESTS,
        NO_INTERNET,
        UNAUTHORIZED,
        SERVER,
        SERIALIZATION,
        UNKNOWN
    }
}

suspend fun ErrorType.Remote.toLocalizedMessage(): String {
    val resource = when (this) {
        ErrorType.Remote.REQUEST_TIMEOUT -> Res.string.error_request_timeout
        ErrorType.Remote.TOO_MANY_REQUESTS -> Res.string.error_too_many_requests
        ErrorType.Remote.NO_INTERNET -> Res.string.error_no_internet
        ErrorType.Remote.UNAUTHORIZED -> Res.string.error_unauthorized
        ErrorType.Remote.SERVER -> Res.string.error_unknown
        ErrorType.Remote.SERIALIZATION -> Res.string.error_serialization
        ErrorType.Remote.UNKNOWN -> Res.string.error_unknown
    }
    return getString(resource)
}
