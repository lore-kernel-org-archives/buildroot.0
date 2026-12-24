Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0DE606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 17:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WbE4AgVW;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=XVZGi0Hz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7835680E5C;
	Thu, 24 Dec 2026 17:15:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kwkPfesef97w; Thu, 24 Dec 2026 17:15:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3088480F28
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798132535;
	b=YHKq9dQXbu2wEPXjUi4Tia/c7eTNXvCb3VGyh+l/FTsutay/0D2yOLQ8bpYV84W7ijsL
	 ZzWU7doPE0cXhGhj1K2cL+OOxZE9ikkjKnAZzWa7SrUvxcqlzwSupM2Gwq+0RfGeJPmTE
	 PYNqS3goIunslNtV3pYArh+qjxIAiSNpZK4fqcTljd0E17+3NGqyKQRDZtDgejg1BbrAT
	 bhtEGsvJ2Y8ggGJ9qm3JtsZ+AD0p6OW2avZIGg9/k4ZX2kI+cVMFrIQfKY7VGQIN7x2kN
	 GUTUEA6cqN2/gWH+ai+ftRxkQvYuIqAAZsuYtCvJxTZ4D8vbjxjzxgE5RxxCxFfu5uA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798132535;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=6l6d1/mrhFB+MyOmu1Cz+oqpgj8UCttrIL1ywmiVk9s=;
	b=MJzpX117fl63UhdFE3VZgjJadQEwCGXzG5pPzg89tUfLJYZaUFW7pbcGLRh7EYjQ7U9O
	 Ink/PvrXY0ta31t3MfERly6iK0TQNU2eW+AVTCG9QTM3+eoXFslEF1rEcUQn00CWQ+6fa
	 CXAApGrsVNyxmbxpoKoHQAoWpElK7OgQ4qJoViOAdnCL5IGcnaP539O6wvRfJper6skC/
	 qQr7zBakzhOp5lV/TCvoT96eoMV/lzce9/ryQZlO7Ef9FxajjGZqouOv91hSH2i3xFBcl
	 M1sVY0gK0nrnRTC1+k9dkOwXuAl0rHbP8Ij5/q/XJg1XwywzGx/lCMgeCL6i+0syhrw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798132535;
	bh=6l6d1/mrhFB+MyOmu1Cz+oqpgj8UCttrIL1ywmiVk9s=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WbE4AgVWRCAsDL26u9ItfHqINdz4SPJ9NIzCXJeFxZI1HB6RNGnd+kIMpyyneYnDA
	 I3IR4DaT3+yPRKdNenjiYXYS46tUhhY7Qx3Okv01HWXdGi4dFYi4sIN59/6aBlsf0J
	 iTpYuyo9Tk3jccHusz9OSYeWEdcDIpVip5j23tgiCVlmY9eD59+4PmoyQ/y/jzPXck
	 Z4yDODsO333Ac6VAaMV1N2toRGfNTQ8NLxLbsUXhkA26L0Z7S5SSCCUkQIRcu9QNSP
	 +XHSLaE0RIqXxIWm++4wBCIyv9cRZEL/dedXE72LW+wufnvHXze8sfdQ9JkrSRIb8d
	 4PWAf6wz7hmGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3088480F28;
	Thu, 24 Dec 2026 17:15:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 149DC75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EED1D402CB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1NAnWkbXBHLs for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 17:15:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org EEFC54019B
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40e::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40e::;
 helo=meupr01cu001.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=XVZGi0Hz
Received: from MEUPR01CU001.outbound.protection.outlook.com
 (mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40e::])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EEFC54019B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SH1PtX5cRYkQWkhDUUuZe81wz7APT9sLq1+8ZL5ARhA=;
 b=XVZGi0Hz39RnCFvKlobNr5hAaAtWqIyFk/z+s9fQ8tjVC0ymCtaz737MA8I0OkzZvbSOp7z0Rro5aFECGKpmQCMTNq0cgtTuoqWGWYNws/SluqOjbo/Mdhr/JYxjNMb204YLgMeZavxtNqnG72o0YUW8RIbd+dHGpwOZPGZJ4Rb8flAXFJX2iglrPSH3DFRwr2A+n8RugeY6WTHTSk3YOe2/I9ZKyoxQt291QcnGwGqdRQFznYyl2N1Avvc8eyv3maFg6TSVuuwuGiUGLPWjkIUv3ZSbWSLS6UM9HgmpBoHhAA9sA2Xidl5vIfvLH3KE14jFAnEafGdm0VbVj6URSw==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0679.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:292::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.13; Thu, 24 Dec 2026 17:15:22 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 17:15:22 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Fengwei Tan <tfx2001@outlook.com>
Date: Fri, 25 Dec 2026 01:12:05 +0800
Message-ID: <SY8P300MB00415FC8C82056C92F668574B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
References: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-ClientProxiedBy: TP0P295CA0008.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::20) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261225-gstreamer-1-28-10-v1-8-cce02d1837f7@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0679:EE_
X-MS-Office365-Filtering-Correlation-Id: da0a9086-f102-48b6-266e-08df61e17e25
X-MS-Exchange-SLBlob-MailProps: obhAqMD0nT+6TxoHw5fNkboUl/ASnSn24wxIBBUJuJEFJ0DNnCz+eFmiuuhxYXe0s1OqmCO5MAFwgeOqf7sQrDBsr81pfbs20IF/qA5tdQBJmtC98TIcqUyYaKCoytu5yvISpr4SRx8A/56eWV2qq82zLx7LeAdzsKG4QFZTEDXeEJu9VrYrISmwLGO87bWa+ioJ0kPnWlmsfQTa51drGEY/KBIKv9ODTvs3aabaBG//45sZzRBuntPQm7REiFAT07ahYWxjAL/9Z2IgPcG4vre4T2QuvjpfzfvqIAGJMZMKB8xZFGBoLuUbjMXKankFiRymcDkxrEylytWH+X3B1qcCKSJUMp8lRqVP23aAynd4rWSG+HGDuX9tfFzIJXf6wlEYBi0I9liHlk2f0n/SeOSJqqFfCXMBAZZUhiGHxX1bKgjeOZfDCV02GcR4lueKf9GMtSADHh1fue3KSj2/A3ifS/JyIwgMGOpRS/SwV2mfcGSuSl8ZzdkA1yxh+mz0YbV7u/hV0lpUaT1J7fB590beqcpHxVOxKrTWzQfKvOUMlHRzGRybhopAky+lVJfTs/8Vsnak2KKrJl+VmHKV95ZtSqiYuBwXl/2W43AsqKy42b/41tjMAaahpG6Vi5pMHIwmhcMezDqE8SaXcSRmBvDGnn2w6IICI3DguzaXwMv5y8SqvMIodqx/DECp2oUsAIr2PYCNB0WppOYmfeu4asmeMl8jpuQPtZ1ojNSXUs5mdJbhewFKvKSpiM8KqtJ2gMmUDBefs/0CUqdYyfoHRrHkwZJyjU2XkQ7/yqazS11VxHFJ/hnSqIqy0iR7m7lo
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|51005399006|19110799012|8060799015|25010399006|260925184616899003|41001999006|23021999003|5072599009|22091999003|24121999003|24021099003|15080799012|261223233016899003|6090799003|1602099012|40105399003|26121999007|440099028|3412199025|4302099013|26104999009|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?bGNZZzZQMTNTNW5NZndzanlES2FxTXNxa0g4YkIrOGhBYVpXZ1kveXhYWFha?=
 =?utf-8?B?YkxFTGNVaC9ISzVGNDd3T2hrcmozTHNtdDJRMGJtSXRKUnpDM2lGc1J3bkox?=
 =?utf-8?B?WjVmV2tPQnVjVklCVGRKdmdGdFlBMys2MC9IL2o5czlZMHhYUE9tYk5teDU3?=
 =?utf-8?B?WWtRbytiSStoQldrMURxZFArY1ByRnJFSUZpckNzSGNpQjZITDFmMHFqQzUy?=
 =?utf-8?B?d3hUeUxzb1dFSGpEQmR1aVRJNEQ1SFowSk5JbnlqV2tXR3FKNEdUNEpmZkpv?=
 =?utf-8?B?alhJNEIyTkhqZlhjbjVWRzB1bVdveU8xNlAxZWo4YmFGdWlzaHltdkNRSVY4?=
 =?utf-8?B?TzFUMFJId3U4MGNYNXJmZ21RWUhEMjdERG5XVlBvVno4akhjbStrTVR3Nm1D?=
 =?utf-8?B?Vm54Wi9XUTVvVC9jTFBxYStOd2tLdFlUTUt2MWQvQ2RLRUo5MUQ2UEp4YmFF?=
 =?utf-8?B?VmQ1U2NKeTNnNlFTWFBoa0RpTGw4WWtXUllscDAra1VEcGhpY056djdtL1ZZ?=
 =?utf-8?B?R0o3QUJ2MndlYnBNS1NOY0JHNVR3eUVINlNTV0RkSG9Ia2Z1Y2Z6VTkwK1pt?=
 =?utf-8?B?RHNXV3Z5cmFFZDRNSDlNTGJmWk5vM3p5RE1GMjJFRnE1cGdYMjJvM3NuK0xY?=
 =?utf-8?B?UmVBMGlPYTBxUnp1T1NWdjkraEc5WVNGYWRXZ0p1dXdIcmxza3d3MmVuQlJt?=
 =?utf-8?B?b0FuOEhEM1FkNkdYeE5xWmk2YW05bFAyS3FCcDFpY1BYMGdLV3lKaXV6aGZD?=
 =?utf-8?B?dTkrNWxucmdDQlVwdDJxVkpPWEpjcjBJNWZRZi95ZGp6YXdiL055MnZXUHZ0?=
 =?utf-8?B?VUF6N1BmT3JTOFd1Tkp6TzV4ZEsxRXI3ZHhXd3B6SWdFVTEyRDMxclFWS3JY?=
 =?utf-8?B?eTl1dXBKdFN5OXhvZlNZQS9oRlBCeUpqMThZRGpMU1NCbkRhVWlGc1JhSWZI?=
 =?utf-8?B?WGpXdWRvQ0xXVW1KbFN4dW93L3FzRWpoTnYxbnQydUFwVW1xc0lPUnc4V0E3?=
 =?utf-8?B?QUFyaE44NjgxTS9pK1NHMm1nVFRmSnExcXVORWJKM2piSTVMTURZWnU5SXls?=
 =?utf-8?B?TkVqYXBNc2o1WjNiaGFpUCtQenNNeFdsZmdmSWlybjBTcXc3dTNxVjdCeFdK?=
 =?utf-8?B?eU9vVnBHWDdXbEdYS0I4dk9ERnZXeklwekZ4Si9LbExGRTNQN0EwRG9LcEI1?=
 =?utf-8?B?QVZhQ245YzA5dVc2TmIyS2lxckc4d29kYVl2bzNjaHNVMXNDbUdwUGhVNGVP?=
 =?utf-8?B?ZGoySEhBUXptdVNVa2NadTl3dGlhTlEvd2Z3MnBwUUwzcUJDdzdYV3N6ZEx1?=
 =?utf-8?B?Y3RROGlJV3F0NElTYlNvdnNtaWh1NE56RkRPdS92RTkrZjdvMjg1R3pWaXZJ?=
 =?utf-8?B?NEsyV2J4S2xKWXhoVWZSUGJsUFllV0ZjaTc5ZW03aGNRR2p1SjJxSUhPL29y?=
 =?utf-8?B?SFExK25keE9iamRDcmViL0NwNUhNU2RNYkV0NHI2VnlYUDVXc1VIR3pWbWx4?=
 =?utf-8?B?OHJ2bjdBVkpka2c4MktPVEJmRTIxNGNwYlJ1cFc2YTQ1SW9EQk1UM2NKbk5R?=
 =?utf-8?Q?OC5egTfFZn72JsB1hf4E2f8OQ=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q050VTZKNUlGaTFOcnh6Rm56cFBWMWk5d3MwZy9KT2NGcU1Ka1RJcnBkWXNM?=
 =?utf-8?B?cUc4SFRMa1o1RHYyYUlFL2owQWxUYm9XWHV5eWEzdTZXRk1DODV6WHhtSU1p?=
 =?utf-8?B?ZUVjUi9rWFpiQ2J5elRCYTNlZ0djUkN4amFSdElIMzhoMnpOQlZySTJURVdq?=
 =?utf-8?B?Y21CdDJJL3Fyald3MFV2aXg5VkkrOUg0c2hwMktVNEw2YUlxL1NCWDh0a252?=
 =?utf-8?B?b2prZDZFeExoamNkUGZOKy9sQWVvbHlJeXRrOTdtTTRZa1NLNUJiUUpheHNH?=
 =?utf-8?B?ekppN3oxNWdwTm5jVWFwTVZNL0dEVCtXRnJpWWoyR290cTVYa05pSEU4TzI3?=
 =?utf-8?B?bDZrRk13OGZUbVk2Z3dMQnlDV21lVUJESTlPTXJEYllIWUZpeWFxeXJ6RDBO?=
 =?utf-8?B?UURCeGZUU1pXcTg3U3hCZnhrcmdKOWMzQ2JvZGdEckFiR2VwMGVhV0dhdTVL?=
 =?utf-8?B?YzZkellFMEEwc1ZsR1dXdmdSb2VmZXNESFBjaDlSRU93SEFhUm8rL1lJMGFI?=
 =?utf-8?B?Slk2Qmp1NkRTWkRsMW1lZGNhYm9qa05QSVNHUWFUamI5K0ZTZEtuVlZxREtY?=
 =?utf-8?B?QUhHbFlLT1hYcUdCQkNDL1hFRHg5SGloLzd1Q3dUa0tsaVVoMGJEZCtJVm40?=
 =?utf-8?B?OENHaU1ZcmIrTnZVUGRwUnBzcDNBVkIvOHhEQ3RzbVZoaDJhWUQrNlhkMno5?=
 =?utf-8?B?WnltNWo3OE1WZnAwVUNtN043WkxEL1VrNWYvaHhSenl6Y1p6Z3k0VmJueUtq?=
 =?utf-8?B?bnJHanBBa1dRVkJ2ZUt3NzMvMS9RTUloTUo0THhFOUxYUHc1RDl6R3JKZHhO?=
 =?utf-8?B?eTAyRkRFKzZEcHBFcFM3SDZQVGpiWUdWSEE5K3U2TVBnUjRnTVpDZUhBcW9Z?=
 =?utf-8?B?UHJYQ0tOWVk1dUFiT1BkQjFlRnFGNVFrNzYzNm0xeXYramMxUFBuOFFvN3RG?=
 =?utf-8?B?Q2dvbTVod09FUllIbFVKYlNiSlNiMkZnNEZGQkx1ajBPeTlBaTBibGFvM1Fx?=
 =?utf-8?B?UjFnVW85ckptelIyNEN6L1VOUFdIWkZ0OFQ2N2dIbVJuaVJXRmdEWGpCSUla?=
 =?utf-8?B?OVkwWjUyakFOMjc4RlJHRzlmWmFFYXliRGRSMUhQUm9xS0JaZEVDc1dka3VJ?=
 =?utf-8?B?WWNNTCtpaFNuS01DenM5MU9aa0FMRUFRV3lYU3FkaU9JMm5lY3p4eW95MlZl?=
 =?utf-8?B?YkZJVFRlclh3N09MWUZJaWxrWjREWStQVFBKYVZ6SGRmM1ZLeEp5ekJBUkYw?=
 =?utf-8?B?cGtjM21vSk5Lc2dZYmdkMDdOUmk3YmJPc1laUDcvc1FBcVFNTUhjR2RrU2pC?=
 =?utf-8?B?KzFOenBVZ0ZOSlllcitnZlYva25ZL2dqQnNEOEFXbDE5RTdVSTZBQ2dvSElH?=
 =?utf-8?B?OGwyQjU0bHR3ejcyd2dlTWd5YzRvSFc4SWUxbEsyR1RoMGZDSEFjMWZuQm54?=
 =?utf-8?B?cjRnMGZkWkVLK0NpSmxxdHphdEZVb1N3Uk5vMExqWVd1ZDhYWFc1UXp4bWx4?=
 =?utf-8?B?TVViamxnd3d1SnE5cUpCL0RFRVN4YzFTRkUwUm1UMHdaUHhQVzJ6eUtUc3V1?=
 =?utf-8?B?ZkFpTFZwRitCMTNUYTRJd1RlNWtqdVowMkJaUm10YVQxQkVVSitVTjBQVmI2?=
 =?utf-8?B?TTRBdDJ3UnZsWnVZenRpUVpyd0tIam1JTFIyTjBKbXBvajgxNER6d2dITWlB?=
 =?utf-8?B?UFJPaDdQUmpQeWZKdVZEdEhHVGU5bEY1UEJsc21qRDc4a3RPdzNUbUI4SkdN?=
 =?utf-8?B?dGRENmZ3MWV4cHh2ZnRhaWdvQUZqZFJnYVBFOFJkd1VObVVCWDFHcGpOTEUr?=
 =?utf-8?B?WXJYQkhhbkJwa1VMQ3hRbXN3T0RtM0dJSG9SRmY4THdEbUdDd1dIRGV5OVMz?=
 =?utf-8?Q?IkQV3s6a2Nwy0?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da0a9086-f102-48b6-266e-08df61e17e25
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 17:15:22.5382 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0679
Subject: [Buildroot] [PATCH 08/10] package/gstreamer1/gst1-python: bump to
 version 1.28.10
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For more details, see the release notes:
https://gstreamer.freedesktop.org/releases/1.28/index.html#1.28.10

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
 package/gstreamer1/gst1-python/gst1-python.hash | 4 ++--
 package/gstreamer1/gst1-python/gst1-python.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/gstreamer1/gst1-python/gst1-python.hash b/package/gstreamer1/gst1-python/gst1-python.hash
index a3d97d7053..98d4ed300a 100644
--- a/package/gstreamer1/gst1-python/gst1-python.hash
+++ b/package/gstreamer1/gst1-python/gst1-python.hash
@@ -1,3 +1,3 @@
-# From https://gstreamer.freedesktop.org/src/gst-python/gst-python-1.28.9.tar.xz.sha256sum
-sha256  e6ad2658fad5b96d99af72ceec7e48995ff792fbda438d34486d189ce047718a  gst-python-1.28.9.tar.xz
+# From https://gstreamer.freedesktop.org/src/gst-python/gst-python-1.28.10.tar.xz.sha256sum
+sha256  d38f4cce390e0d4edb756277b99e4ff152c289ef7e99f9e0306021050e33bc6a  gst-python-1.28.10.tar.xz
 sha256  ea3ad127610e5ded2210b3a86a46314f2b3b28e438eccffdae19a4d6fbcdb0c2  COPYING
diff --git a/package/gstreamer1/gst1-python/gst1-python.mk b/package/gstreamer1/gst1-python/gst1-python.mk
index a3abdcb298..46803aa915 100644
--- a/package/gstreamer1/gst1-python/gst1-python.mk
+++ b/package/gstreamer1/gst1-python/gst1-python.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-GST1_PYTHON_VERSION = 1.28.9
+GST1_PYTHON_VERSION = 1.28.10
 GST1_PYTHON_SOURCE = gst-python-$(GST1_PYTHON_VERSION).tar.xz
 GST1_PYTHON_SITE = https://gstreamer.freedesktop.org/src/gst-python
 GST1_PYTHON_INSTALL_STAGING = YES

-- 
2.56.1
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
