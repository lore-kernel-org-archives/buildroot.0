Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1105C606A682
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 12:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=V5qooZBU;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Z4x7yGH5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C918580821;
	Mon, 28 Dec 2026 12:46:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LU_LX6r9JjNI; Mon, 28 Dec 2026 12:46:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EAA9E80805
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798461996;
	b=bLO3THApNHn3fETFqAWhjZ8PZXmbdz7CLncBmMd+0KC6Y63jbOr9nOsa6WUi66JjnKCD
	 rQTjnQAHhbAXbBbyBvA3q0ObdApOW6+dfIec4pUQje234kk4DpfoTwSEWZxKqdUxoAsl4
	 9KlSsRDeTTYcF/tsLr8WkZRVtNk9/bYKLoaAAz/kY/kgqcz6Qwy/Z7s36/btFTZBkFJPr
	 6ETVjtUHTbXh27jWvErEi2aeXJOaSIRhiYF8DDfilM9CXRJHNHLpyzVWAMosb7bbBay9r
	 h8y17PZJpRdmAIH66uI5htHD0pIs3eb1uTx5iaBrHjCBC4SAG2y7eZ/LRIeo0g2qiqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798461996;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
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
	bh=bZXXZS/tezdaHvqgYLpIkwFXtpm+Ojzj5llN3T2nMIc=;
	b=f2vidfxCWpcr6vGm7q0HzNTe6CirRESmOkM8CsPptSHfJP/40t/qqWx1lYQB5qxBTytK
	 6HBV5HGVJDa4i3EuL4bZc9xtYxoVxMxiDXuPIePnq6jY0/zbEfwvJDDM8JmfqRK/zfvc+
	 qbV447xFmKh+nmBNwYK9Pk4PZmC0s9n6xT7a+aNv3rDE5EKQRwC8D1PIOlVNY5w7Jyb/0
	 s8FBUk7rFcmWE2THCzs7aAzsB0PwbutYtCTGirkcngxJd/tOKxgNGNAr48pTpLZtGW9oo
	 Qa6UJvkzTvLLJt2h1Rba+CczsMXvFE0hbap65WGPoPl1sjHt6TrP0IM+a5Jx0zYlaVw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798461996;
	bh=bZXXZS/tezdaHvqgYLpIkwFXtpm+Ojzj5llN3T2nMIc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=V5qooZBUAhqJT/RE38E0cYwAdR/+PuEjdL7k5TE3ICEcvWGcLqwrM5G65Au6KcNeN
	 FndPa0F7lyZMgH6uVDwgYfApD9eKEbZnnmltAQvvLy/UEvXrn5iJq1kOq02tkRV7Up
	 Kip5iB5uJwJLjjVuPRErUHGsQQr6/IDyZPjvYzLg/fZAz9LUVJK8gDqOueU9JGd7Kt
	 dosRquSMGxH/0Y1zkjrDH891nsVPz4mgSthp7UJBdYI178+iJnBXTWxZ5HfeqiPqzF
	 wBiUC07MiTJg4oWzVJPkbE9dDNx6vCWfqC7zAfRLhjg+c4XahZwAE4zMw8GbimiWY9
	 pfEIZNf2xs4Sg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EAA9E80805;
	Mon, 28 Dec 2026 12:46:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DA44449E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 12:46:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D7D5A4056E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 12:46:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XabD_VyM8bfG for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 12:46:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D71BC4047C
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40d::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40d::;
 helo=sy8pr01cu002.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=Z4x7yGH5
Received: from SY8PR01CU002.outbound.protection.outlook.com
 (mail-australiaeastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D71BC4047C
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 12:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IkFn0nWWvvOJf5ds26X1KcokXYZJHyT2RV00NBmjvmA=;
 b=Z4x7yGH53OouhtZ6+SeseMUn3F1DU2Wmdfl+TllF16+7huzW4YYWzYAClss9uDsQdnAueehckTR7J1Nn7iLV2ckKUleuut7YebDVO9Rl1zsJdZaWbHrVk2U0FMxHmkhwlHpsbvGZk2Dsw15/BL58OWMesMAx2zx2yLmuvWGfIjSdtUlaWQmKl2VVwOoh19cKXk0gzYEQPB5uuJKi6j3GKm3JUCgo82KgYEbYP7g/QAULrBKeyMknB7ae24Du7iUmE0JgSQWCHE431UPP5fHrqf21fR4PbdfNoH/agpW4SJ5P7BoBHA/9uUDH4L8GItoOHiz2FMSkfc4CxJr6o9Yi1g==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 ME0P300MB0767.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:22e::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 12:46:24 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:46:24 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Chris Packham <judge.packham@gmail.com>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Fengwei Tan <tfx2001@outlook.com>
Date: Mon, 28 Dec 2026 20:45:53 +0800
Message-ID: <SY8P300MB004188EB06BBE79AFCB26480B522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <SY8P300MB00412A5E8436454063E3AB8DB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
References: <SY8P300MB00412A5E8436454063E3AB8DB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-ClientProxiedBy: TP0P295CA0040.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:4::13) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261228-bump-gst-shark-v2-3-6b956b2b3371@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|ME0P300MB0767:EE_
X-MS-Office365-Filtering-Correlation-Id: 2487cf7b-dbdc-4a1e-084b-08df64e09497
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|15080799012|23021999003|5072599009|22091999003|6090799003|24121999003|41001999006|51005399006|261223233016899003|260925184616899003|24021099003|8060799015|25010399006|19110799012|26121999007|3412199025|4302099013|26104999009|440099028|10035399007|1602099012|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?aElsK2cwN0FSMCtZcTYzOWFlTTQ1cTM5d05VcWZGbE5ZQjQ5bFliSEdLRHpU?=
 =?utf-8?B?NFNjUUhLVW4rMzc4T2dMWGVZeG1sQWcxYnJRK0VqRkFydHF3bURvOEFhRTY1?=
 =?utf-8?B?c04vbWUyYlAraDFrYWYrb21WazZQR2xLcmpkQjFsUEprWllsVmJhbWxDTFBR?=
 =?utf-8?B?L09wZjNmZUhOMGxDNFAyMUJndnNPNEtjYndFNjNYTUpBc2RqRFZBeXc0amJk?=
 =?utf-8?B?bUNnbUJMc2Voa1F3a000ZlJZeVhCbXVDUGJRVDllRGVJTGhsaDZxanhIWENr?=
 =?utf-8?B?cDBKNlVkMmlXQi9EbThIeFUwd3kyeURPUDlTNGdQZGxmRnNFdlh6UVQrSnRo?=
 =?utf-8?B?cWFaTkdsVDRlU0NmK1cxeE10U2ozM2s5cy83RUU3Z0pBcTdEak5KYWJyVFYy?=
 =?utf-8?B?c3dnYXdLejJhQ1NBbHF3YnlEN2NOek15WkIvWGtRRUR0UmtWcXR2blBsaUVQ?=
 =?utf-8?B?MHRocXhjdVlUMGpxSk9ZdHdOUUNOMGNiQWhIamRPeXprYStSUDI4eFUzeGdS?=
 =?utf-8?B?UjZDNWEvMzRiK3ZRSHpqdEdUVDdIbTBwcGZoazBEMUJUSWVDZ0pjaVAxc0hN?=
 =?utf-8?B?SHh4ZDN0QTZ2ZzdXUXY1YS9VYlJJTkNjNytYMU55TDdKeFF5MVFXWm9OMmtQ?=
 =?utf-8?B?YU1xV1k1UlpvUXFxMElwNko0S090MUEwcHoxUUplMFI3WjV4a3RFTjl2MEo5?=
 =?utf-8?B?dTRxSml4NW9rWUpmeUg0MWlkNGRDS1R6QlRFRTVkYk5QR1dKSmZqank2ZVNT?=
 =?utf-8?B?djlKL2hqVG5BV2xHSlppODdzZXNqYkl4RS9JSDVya3lBdVNaSW41ZEhCVFZJ?=
 =?utf-8?B?b05kdHA1UXZZUjN4SU52enpxM3RSUkkrSWwxdFdKRGhLeVNXeWFoQTBnRmEy?=
 =?utf-8?B?d21HaUxpS2t2cTRzdi80UFkyR3VaTjRVUWZubGtHdEl0WjNNd2R2RU9rL0tu?=
 =?utf-8?B?TDh4TzlmQjh0Tmo3UXU4bHc3R1FENjlpT1kxckFaMUFTOUNyOWNpbG1PUkY3?=
 =?utf-8?B?RjcvNVlucGhPMFNpSCtlRVAwVlUyUFhqQllvR0xreWhsOG1wNVRzTm91cEdX?=
 =?utf-8?B?WTRmdVNBbjlqMlNTajJ2VlErelJ2em1QQXFxZndMYmpmQ1E2MkJRS1g5Ykow?=
 =?utf-8?B?SXhjczM5S1VYYmR1RWU4Z2hpQk04aG1vSlVpSHkzc0cycWhkWFpVNVkvckdl?=
 =?utf-8?B?cnNWRkxLVDFwYUxETVJtd1c0RUJ1N3RPN0F3YnRSTW91UVcrUllrTGtOdnV2?=
 =?utf-8?B?dktFaWc3aTZsa3ZlMUJwcUVJTi91KzZNNXZpTVBrUVpKRGxtR3BLRTVmZ09X?=
 =?utf-8?B?eDRHcmZwSFhzQXBqdHRwZWp6QWxRSWhNUUVvUm04SnRvWXNoak1paldhUTZS?=
 =?utf-8?B?NnNYN2h4NjV5dGhOL2RQUmxBUDNhbnc1L3JCb09weDMvT1VMdDJZZ213U1lh?=
 =?utf-8?B?QXlZVDY0ZGkzczBoc0kvZHZ5dXVPODArU2tudlVDc1NnMlc4cHFOM3NYelV4?=
 =?utf-8?B?TGFsTDE0cm5IRGdlWjJsM21SelVRS25vc2FkbGx4d3pqdzFqZUpsL0M3M2dw?=
 =?utf-8?Q?wNxreuF6KcKS4OzsSmyid0Xns=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q012Z2Z4dnB0OG43d2dnTVdVVUNiOGdHN1dnU2ltOXN3OXBRY1N5R0Q5RDFL?=
 =?utf-8?B?Z3BEQmFwWkRMRFdYOFRDKzZ4WTlENkJGNFk5Q3NWdWh4TkNNd2xiUUR0Vk9N?=
 =?utf-8?B?TVB0bFdoRlkzRWpKczZjd0l0YU9xT0N3cDBvS1BFeEJqWTdRSWVMcHZQSk80?=
 =?utf-8?B?WjF6dWNhdEEyRTJyYWNlV1Q4UHNDVFdrWmlSU2FmQXV2cmMvY2xXdXZKWDlt?=
 =?utf-8?B?eEhrSERLRTJJeGd4ZjFSWW8vSzRLRUVVRkJLbDhRK2d1R0FZNlNvbjZqN1lY?=
 =?utf-8?B?ZFo1NWo5U0EyMTlrekR6QU1zUWZWREpObGNNSlhyWkxKdDJTTEpBT1ZaV2tn?=
 =?utf-8?B?bzdLclllQ2R5dFNYTXFTamw3Q0d5VSt1c1N3cU1Udk5Gbk9TZmFBRUV4emRm?=
 =?utf-8?B?TnVoVlcxd2NrY2JBeGR1K2NNRk1oZVpjU3lKK2RRdFUyaFp1czNPRS9HY084?=
 =?utf-8?B?aDdkU0cyb3NsbFJUZHdIMFFmeENNUHZNRXVkRGFuZ3dJY2I4bmFNVlNPdTh4?=
 =?utf-8?B?U3ZKQUhwWFlGaGVtOW5vb2t4YTg2QWhEd0NKd1JYbCtERVIwOWUzWGxqRkhX?=
 =?utf-8?B?NVduU1VYY2hzRmlPMTR4dDhGTlFGck54U2R1WUNTVjVKRFZZb3RKMkFMWGR2?=
 =?utf-8?B?TFU4Uk9HeGJmaVplNkkyRFJxbHdUTXU3bTlSaXU4UEZBaWZjRzNxbnlBcmVn?=
 =?utf-8?B?RnBRb05NVVFCZHJXS1RpczhORHBMa2xHMU9JeFNjTlVxU0FkYktIUGRXM214?=
 =?utf-8?B?VllKa3JNVEV0c0Njc3RJdGtMWVRVV1FSMUxaeDBHWEFUSm9PNmFybnFRWEZK?=
 =?utf-8?B?bTV3WmNhc3IzM2NvS2FvVERTZnp0Zm1zQVBGWU9QQnIvQVBOODdmVEk4WEFS?=
 =?utf-8?B?c0RnYXBTQThaU3VhM0owWTNENWk1b0xwRGNHelpqaURwbjNja1lYKzRLQnF3?=
 =?utf-8?B?dmJ4RWt5Wkw5cm1NTVBGTXBmKzVnM2drYW5UK045dHlYSTBWWC90RlZFcDRN?=
 =?utf-8?B?eWFXeXVnY3lraW1tbDFLYTkwbmRScW9rT3FRZS9VWFA2c1pMMG5JRHlIRnEx?=
 =?utf-8?B?aDBHcjRmb3JpeHI2NXJ3ZEptOFBTNU5NNWNtZlF3blBEeEM1eTFzMU5CNzZR?=
 =?utf-8?B?WnBha2NRQ3czWUs4OGozaWFheHV5VW12OENYeEcxQTFmR2R6Slpxb1VSM0V1?=
 =?utf-8?B?NzJNK0tTcjNETzdoQ2h6M3MwcnZjZWpoeUxidkNIdlNtdjN0VnQ3YWNmaUEv?=
 =?utf-8?B?eUhoTTkwdW0zWEd0WjZ4UVBiWHg3V2NSc013RVdVVzJ0M3owRi8zcGNzVUMx?=
 =?utf-8?B?b1BKRHpQWmpKdmFreEhSd2oyY3dGNVJEVVlZeWVHNW9iMkNTMWtQOGc5NERy?=
 =?utf-8?B?YmtwRWhaTkN1VlZnSjZwbU1QaktLUkpuQVBpYXF5Q2owY3EyeEdFOGc3YU9v?=
 =?utf-8?B?RnpEc3NLdlRhTXFNK0xqRzFsZWZRTDY5WVlTZ25vMXVBNlZCRC9mSkFpRnd5?=
 =?utf-8?B?dlVSZGVtL0xTeEhGbnhRNTJCd2FjSW5RNytEZVZhYUFBOCt5dDI4TXlLYzNy?=
 =?utf-8?B?bXNERG82cTlobjVEU2xPRThmMFRONGgzRUtDcCtCR284S0VDS0hkbW8wT0s3?=
 =?utf-8?B?amh3UitZNUh5U3I1RDZDRzhtU056MnVXbGlRdks5d1pDTVlscVU1NEtUU0Q4?=
 =?utf-8?B?c1VkdytiUGJWWWs5UzEwd1ZpNGd1d05JZmdmOERzS012WFZUVFdjZElydDJN?=
 =?utf-8?B?ZnFoQm1FYTFrYnVSQU9UYkRjUTlYeWpLNVpNNHdaNklPd21rMnBFaU1QRkpv?=
 =?utf-8?Q?hNbmtZH+PXc3UpMHcYG0PJ/djYw0NPBCKhHB8=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2487cf7b-dbdc-4a1e-084b-08df64e09497
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:46:24.1084 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ME0P300MB0767
Subject: [Buildroot] [PATCH v2 3/3] package/gstreamer1/gst1-shark: bump to
 version 0.9.1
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release notes:
https://github.com/RidgeRun/gst-shark/releases/tag/v0.8.2
https://github.com/RidgeRun/gst-shark/releases/tag/v0.9.0
https://github.com/RidgeRun/gst-shark/releases/tag/v0.9.1

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
Changes in v2:
- No change since v1.
---
 package/gstreamer1/gst1-shark/gst1-shark.hash | 2 +-
 package/gstreamer1/gst1-shark/gst1-shark.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/gstreamer1/gst1-shark/gst1-shark.hash b/package/gstreamer1/gst1-shark/gst1-shark.hash
index ed3eff4132..a2538efce4 100644
--- a/package/gstreamer1/gst1-shark/gst1-shark.hash
+++ b/package/gstreamer1/gst1-shark/gst1-shark.hash
@@ -1,5 +1,5 @@
 # Locally computed
-sha256  d6fdfca8523412a30ce1a942ddabcbaede440623b69c9bb480a1006f4a28a112  gst1-shark-0.8.1.tar.gz
+sha256  100956d76fc4c211af927bb5359768cb4d10abfd7c33c7771fb4823f343fa9f9  gst1-shark-0.9.1.tar.gz
 
 # Hashes for license files:
 sha256  6d191b8f1fa03cabced18b8e48fddbf960a19f965bed8491e76ed62238f92f0b  COPYING
diff --git a/package/gstreamer1/gst1-shark/gst1-shark.mk b/package/gstreamer1/gst1-shark/gst1-shark.mk
index 16ceeb016b..31e2f6c27e 100644
--- a/package/gstreamer1/gst1-shark/gst1-shark.mk
+++ b/package/gstreamer1/gst1-shark/gst1-shark.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-GST1_SHARK_VERSION = 0.8.1
+GST1_SHARK_VERSION = 0.9.1
 GST1_SHARK_SITE = $(call github,RidgeRun,gst-shark,v$(GST1_SHARK_VERSION))
 
 GST1_SHARK_LICENSE = LGPL-2.1+

-- 
2.98.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
