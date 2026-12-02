Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2178C606A31A
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 11:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZFkqDW7E;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=hDt6bW8P
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ED36C40913;
	Wed,  2 Dec 2026 11:23:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kud6NVEcCNvV; Wed,  2 Dec 2026 11:23:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 681D340612
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796210619;
	b=ZrqDHii4RfR+OCzuCxXlkr9tEO8AO47ACodu+s+lAlF0Wt2d5YbCdnkA26wGVHrayNnS
	 Izjg/N4TkHONISv0T1fcHYIhK8NTXu/+8bCWxGS9bStNs33kjJ1pj95QPZRreCSeTqTdn
	 K+KX5DRMNBrPYhosiyh6RuRDrVW6ACqYVkWoPB9P7xZa2+q29yYPtCktYnZdYmH1P2Yfu
	 dBmFmZcLjqZZ6O6xtbitvbu5X6hwq1PZlpyIgk5LQ373f398XX5l2NJOWkyZUrdnlsj0t
	 Zu0pbTy6gAmBNYd4wnk7vIBFtvg054oxlO1GW68HDUL+3geYsd3w+oCiGuB7oZ219xw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796210619;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 X-Change-ID:X-ClientProxiedBy:X-Microsoft-Original-Message-ID:
	 MIME-Version:X-MS-Exchange-MessageSentRepresentingType:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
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
	bh=hrVzfWtehsnew2MCVUgRRtIvql37rgSsFrh7xHGY0XI=;
	b=fzj2pHIFFOB1h5r8zYIFfs6aQEpvVQiyIujwdv1Yorf1A11rCQiaAi3p+atKlPdP1+Cd
	 hYdTI94HMLJn+6NBKB32tSZPbDrF+EBNrNdSWUTpeilAvqqisHSD1y+ancEuAUdM5Pa7G
	 6mpUutKPW2lm4GVURqCf3PNZ4aZfmmyPMyB/XxZFzQr97GMzLbad2AKF5cwMygjaYyiAZ
	 tPR3fbzpn8lFOCINYedf0UezT8LUGXDWAloJUiOPgtYVIwXyY/2uv2kkkYeNHkVS7ZeDf
	 NgbHziJDXBHqRNdv/axIgVZutxumpJzCd8sJVeAravCItQM9yggpKxg8FZ57EFG/I0A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796210619;
	bh=hrVzfWtehsnew2MCVUgRRtIvql37rgSsFrh7xHGY0XI=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZFkqDW7EyBsflvtEBsvidJZ947LgrOZo8hjbrFSg9CZ5c82mYunuZB1/LpyD1IezS
	 XfF1QCxYvcFJOAWZEVqX5SgohfhSOrhsiyMvUMpmFG97ACFzkXp+Rhv+VGyg3A/7PT
	 zm2rlWWFLrviPCoTxoD9lq/+lOVOvbtQJBPrqnXdAq5NNIam9nQXyhi9nMgxDiNyb3
	 TPjNL1UMWP1xL+CldPdF0Y+OJbMCXM2hLL5oIC+O3EnRyAS1ix8QzFLpmujv2Bo7zG
	 1Y6jD8CgXR+cwMdUDHQp8xgqoJx2FLw9bjNifuK4QzWu84QHwhL7j8Gk3O6GWDPtyc
	 k3FRtGzlv/EXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 681D340612;
	Wed,  2 Dec 2026 11:23:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 188B8765
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 11:23:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F244640479
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 11:23:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rtsItfXuONDh for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 11:23:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E921340179
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40d::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40d::;
 helo=sy8pr01cu002.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=hDt6bW8P
Received: from SY8PR01CU002.outbound.protection.outlook.com
 (mail-australiaeastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E921340179
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 11:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iz/bz2D091wnty0k2lNkJUL6r8JXyUk1dtSAj1B3Qzk=;
 b=hDt6bW8PPTQMuTklcUfIAdf4KdxMIR48aToDWx5y6iFC7gbrtYPfnWOc7Tvbz61F7NNP+JeGwYN8rHnBq2o+MeiaMNmYc3TTr/htXg//vyDYDVSge22HDoKUjeoZ/CSZMPzux/OJ9Tra1uOrOp7MXv83dQYdCnLfLUI6n9E9AOUXqTtRNIVGT6i19JZLounRel84nIf6gwLXn5TJ15Cz6UN12R2kPU3DtkoU+Sae8GHh/klunEWkcQF6l7wWBvq9w5a2D/hQpwppMN/C5HP4huJw/doKME7T5fwAocUW21wa1IJnVAD4DOc7KSHFjhp3CBasigZr1Vq+HhPxQVc63Q==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY7P300MB0130.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:238::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Wed, 2 Dec 2026 11:23:29 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:23:29 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Fengwei Tan <tfx2001@outlook.com>,
	Moritz Bitsch <moritz@h6t.eu>
Date: Wed,  2 Dec 2026 19:22:35 +0800
Message-ID: <SY8P300MB0041A542AD065ACC6A038A90B54C2@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
X-Change-ID: 20261202-revert-multi-def-workaround-f0bbca1655a3
X-ClientProxiedBy: PH7P220CA0015.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:326::20) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261202-revert-multi-def-workaround-v1-1-eb7ce87b9c9d@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY7P300MB0130:EE_
X-MS-Office365-Filtering-Correlation-Id: 41c348ab-379f-4e96-1cf2-08df5066b0a6
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|23021999003|24021099003|24121999003|22091999003|15080799012|19110799012|8060799015|260925184616899003|4140399003|25010399006|41001999006|6090799003|5072599009|5062599005|10035399007|52005399003|40105399003|26121999007|440099028|3412199025|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?bEtoT2RPeXFQM2V4V3N4d3hUTU1adkRMV2RPeTJJTzlqSmlSNVIzMHk5NlJY?=
 =?utf-8?B?RXhscUtWZVZJOG5DU3h1a3M4am5nWVZScGNraUF2ajZ1Y0ZHdlp0cjYrR0sx?=
 =?utf-8?B?U1JtYUo5bmlGNkpvMExRYlRYSnZNOUtKbHZzdmMrOWRzZjJiTWhKUXdRYlhz?=
 =?utf-8?B?a0VLOGFJeHJTV2F3OHdMODR4akpCUW12TnQrbm5SOUFyb3VBMlRqZGMyb0Rn?=
 =?utf-8?B?dWhnaGxWY3lSb1JPa3d1UjRmWTFZeTB4eHUzMldJSzNQRFVMRGVBWFhUQWR6?=
 =?utf-8?B?amJORjZ5aHlVRGovTm1Ua3hmczlFeTJ1VVBrTWFlK1JwM1M1SXZkWnpyYXFn?=
 =?utf-8?B?YVFPVVA3MmVqd0EweExzTk5RNkFKakZGclc3N0lsTmY2amtBenMzRmU1c29t?=
 =?utf-8?B?TVJURDd6ZHJkOTBMeElxckNDbEtnRlFOTjNlSUlFVDdEUXQ2NmUrV3RHcm9i?=
 =?utf-8?B?dDgxZ2VRSkZLc29WdXVzbkFXbmM3czRpTFpkd3FtYzdteDdKSVQrYnZuS0d6?=
 =?utf-8?B?VHY2Zy9pUzkyMXprbFpvanMreEtYNjBWQlNEN0xvSW1xTU9tTkVWKzN6a09N?=
 =?utf-8?B?dHd2UlNTWVpNS0hLSzZ5aW1uRlRsZ080c0oxOGVoNDZyR1hOaDVoVXpiL0xF?=
 =?utf-8?B?cHJEajNhcE5wM21makJoMG5SVmVaT3MyYnJoZWtZWTYyYmFnMUZST3J4eFc0?=
 =?utf-8?B?R3l2WXNRMVRNT1YvWElieXRVL05DaHJKd3BaYkJhU1Nyd3lzdXdKaGdEZ1BB?=
 =?utf-8?B?cHZYQVdBWkdKL0hHNTQ1WFhZcTQ0dDhMYUdIa2YxNThwR2tWWUdwQk9sUUlT?=
 =?utf-8?B?enQ3a09QWFJFdWovRWNlZWxIZHBtN3BvUEs1akROWnJGaG5ScW1hYzU5Q3Nl?=
 =?utf-8?B?a25ybXMveUxJbHJTcnkyaXVYd2FxaDRPSG1hUTdieDdYM0UyUlJyNE42bmNu?=
 =?utf-8?B?WFVXYUhxak5FR0RzVGlWTkxqK0YxdkliRXNFWGpKRU5MZUtOQmV4Wm91VCtX?=
 =?utf-8?B?RFpiNW9oanI2UkJEV2VJempKeStBU0FzREhzY0VIWFVWeTd2RE51L2FBMjlw?=
 =?utf-8?B?VGJ6Zy9hMTIreEVudXhLMERXUHhkRGdlMkFKSDk0WEUwYmlZTGRVeDNFYjJX?=
 =?utf-8?B?dEtnWmlsNEpxTHVMSzF4bloxM1hmd2t6TmRuelllZ28rS0R3b1A0blJxTEg2?=
 =?utf-8?B?dTl4NUZWcC9admZRNUYwVmc1YVRZKzRyd0NMdko0NmlJUnEvYjNBYTZhM0s3?=
 =?utf-8?B?cXoyVSs4cHoyTlJFOVoxUVJ2Rld4U2w3dStCTU9uSUo5Vk1pSDJuS0Z2dTBW?=
 =?utf-8?B?TFNRNjJCQ2hKUlJHUU1XZXlOek1BelZUVWVrR2d5ZW1oSjVhd1g3UmpIZ0p0?=
 =?utf-8?B?UkJRZkVTd1RyZHYzTFp0MFlpZC9BTTFzcXBsVm9qbVc2M09JUzFaLzlyalRn?=
 =?utf-8?B?M0dtMll4a3lNWFJjeXM2TEN1TWJXc0kxN3AvbGFaeTFuajhZbWtXakVNdEFC?=
 =?utf-8?Q?BYEQ5F2xdU5wRGUrgV9PLuMgCrW?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YTdmTm1sMnBSdnBzdEk0UGhnU29raisyRHZSem9SckhsOGt6Uyt6em9HclhO?=
 =?utf-8?B?K2lmSXhDZmdJTHFFVmFyekN6VVlHS3N5QTRPZTNzajFWV0hmaTFGaGJmMTAv?=
 =?utf-8?B?UGNRSEVaQ3BndTZsblpqRkNvODRyeUU0WktyQ1RJS2NNOTlXSHJkVjlqR0h2?=
 =?utf-8?B?L3pnRHFXdFpwVlhGckY4T2JiUjZxU1BNeHVUclRuQ1craUpIVnRYZXdmMFpv?=
 =?utf-8?B?aVArUjFvN3piN2lZZURCR1FVY0tOUzlBZ0RPUkExTmIrSnRoYU4xYWxReklU?=
 =?utf-8?B?OFVTZXNaUi9CRHhXblNDUEFpOFhXQTdBZFN2Nml6TkUzVWZyUHRSM0taQTha?=
 =?utf-8?B?WmVHNkhiQ0M2VEhCVnVOUEVaVDhKNXV1VGJXYVhobjVYZUszYmxTQnplZmJW?=
 =?utf-8?B?RkVKZFBlZ1RMUFp5MTVicFNOMWVPVmtqM0phVGh0QVlmY3hMY09yTU16OE5x?=
 =?utf-8?B?SFVTRUtoNUIxZ0JhZ2tETEJBVTFwaU0wUHNJMU5KSGVPOTU4Rmx1aFU4SmtG?=
 =?utf-8?B?YWRIMUh3MFhXbDIwdUhad2ZsQTNiUk9yVUZKZVBoclN6Ny9YR2ZrMnJ6a1Va?=
 =?utf-8?B?OUlnMUVSK2o2UjBrMWV3YnZxTkVrdG9PYUJTZDVBTEZmV085Q0ZoWXJ4TWRs?=
 =?utf-8?B?eFpaMXZ1YUZZRGthVWlvVEZqMFNBbjlyU3FCNTVTcE5hcmcyTndhc0lLOHYz?=
 =?utf-8?B?R2ZtMjhEUHU1dFFnaGdoWHluUWFSdE5HaXBocjhJOFR1cG1qZTZRcWxYUDN3?=
 =?utf-8?B?SUcyVUovalhjL1ZZYXpVSHZPOFFSVWZYVlNCUldrUUdMZkFOTGNiamdRd0pr?=
 =?utf-8?B?WjBieHlZczRqVklDV3RmV3hRa01mREE0djVxdm80OTI5QmdYUWNkV3hxbnZj?=
 =?utf-8?B?RHhvc3o3RWlEYWE5OFNsWUhqVkh3dWp5aEtOZUowempaWmFvdlVmcHBqUUV3?=
 =?utf-8?B?SFFqdG5WZ2dXVlB6d3ArdVE3YUtjMVpNbHpncXVMdk9iMlpUVnpHWGJGd3U3?=
 =?utf-8?B?K2t1cGpZN0VRM3NLUTVvcmlucUtJQlRIdEs3aVNkc1h6UFlEU0VPSjVNZXZt?=
 =?utf-8?B?MEhLZlNnQ1d4Z01tZW5BdGFoQU5YNU9DYjhrMlVXZkNkTXRwQkxXNG43QmpL?=
 =?utf-8?B?REFGdzB1aXVoSzZrSkc3SjlxSGxOWDJJa3R4NldkbG5oNEtmMjBjOHI4TXNY?=
 =?utf-8?B?MWgxcnRmeFZ1eldTTFRvN3NGNHJlZkcrV3dnZThUNlJ2QUdrR1dpMVl6OFB2?=
 =?utf-8?B?TWpZbnFORkN3SlBKRGlnS0d5dW00WmE1ZUYvZWl4NXBNRVZscFBZMEhJRmpn?=
 =?utf-8?B?R25hTTBBczhWRUVWQlRtN2VWdXlqbjdQZUxkVFk0Sm5QanRiWjc5RlNJZHJo?=
 =?utf-8?B?dWJJRTVtdVNYVGpad0lHYVBHM1VJdmhZSXdWUTZvY0tranJWbzE2SEFKa2FR?=
 =?utf-8?B?dlZlNkJmdHZNWXA0dEx3dW5EdVdsekFaMjFJUFJITHRHWHMxVEpZajg3aEt4?=
 =?utf-8?B?cjBpZ3B0Zzcza2h1NkhqRVpCY09DTXB0aU9pb0xvVThwSEFPeklsclptNmZi?=
 =?utf-8?B?UWxzQ0I3KytIM1dzb2NaTG13Q1pIYjhyRjVyQWp4aTM0SjY2RW04VURyNitt?=
 =?utf-8?B?enVhMUxIRjh0aDhRWmtxTm1MTW9JSm9ZZkl6SzNLK3JNZkVmZ2RCWWx1WjNB?=
 =?utf-8?B?SlpXTFdwNlA2S1QweHBxejZmMU5Ra2p3QVpMakNoV2tvdVVIWktSQ0p3MXN2?=
 =?utf-8?B?b29LL2V2ME80ZXZjZ2xJamVpVG15VGZBZW4vMFcvT1k5QzZ5SXcwM2N2cnc2?=
 =?utf-8?B?RWt1U0NDMW1Lbm9qZGtSeXZPY3VNNjdmVnFkZ21hUTNuNjNYVlQ2cUhJTzRH?=
 =?utf-8?Q?gVC6HJax6wE53?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 41c348ab-379f-4e96-1cf2-08df5066b0a6
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:23:29.4178 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY7P300MB0130
Subject: [Buildroot] [PATCH] Revert "package/pkg-cargo.mk: fix building
 cargo packages on 32bit arm"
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This reverts commit f439f7c60b3734d3920c32aee027c2cb73621682.

The workaround was added because Rust compiler-builtins defined the ARM
__sync_* intrinsics with strong linkage, causing multiple definition
errors against libgcc's linux-atomic.o when linking 32-bit ARM cargo
packages.

Upstream fixed this by marking all intrinsics with weak linkage [1],
which landed in Rust 1.82.0. Since Buildroot now uses Rust 1.99.1,
this workaround is no longer needed.

[1] https://github.com/rust-lang/compiler-builtins/commit/ab63499685c2c0122a75291afe8316f67b9349c2

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
 package/pkg-cargo.mk | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/package/pkg-cargo.mk b/package/pkg-cargo.mk
index 47a6353f2592..af8d925e17c6 100644
--- a/package/pkg-cargo.mk
+++ b/package/pkg-cargo.mk
@@ -153,15 +153,6 @@ PKG_CARGO_ENV += \
 	CARGO_PROFILE_RELEASE_OVERFLOW_CHECKS="false"
 endif
 
-#
-# This is a workaround for https://github.com/rust-lang/compiler-builtins/issues/420
-# and should be removed when fixed upstream
-#
-ifeq ($(NORMALIZED_ARCH),arm)
-	PKG_CARGO_ENV += \
-		CARGO_TARGET_$(call UPPERCASE,$(RUSTC_TARGET_NAME))_RUSTFLAGS="-Clink-arg=-Wl,--allow-multiple-definition"
-endif
-
 HOST_PKG_CARGO_ENV = \
 	$(PKG_COMMON_CARGO_ENV) \
 	RUSTFLAGS="$(addprefix -C link-args=,$(HOST_LDFLAGS))"

---
base-commit: 5f9c26e49f8dfccc79520547ee3eb5c73a85541c
change-id: 20261202-revert-multi-def-workaround-f0bbca1655a3

Best regards,
--  
Fengwei Tan <tfx2001@outlook.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
