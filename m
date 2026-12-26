Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D95E606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 12:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Rddnwh4T;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=XMOQhWZz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 316C780BE5;
	Sat, 26 Dec 2026 12:43:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sH8HmInKuxcx; Sat, 26 Dec 2026 12:43:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 48DAF80BE9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798288990;
	b=fDmEXNPTdR0W8NzOIIrDY2sBTAv0k+SufpU7a4gRUPwlYXCfrcV0Arq+ADnfrFPDmxoj
	 hG5xf3lkcQu98COo4BmrKJuj7jegv1AtC3gE+ZTTvmYuK5J362J3iUDjwme3FbnW+u20p
	 kjoovuMtTsbh2psqBpWBrsl8eBh3v50GesDvcYaee3JbFDpA0odgc2uNSzHrMEAvjGKe/
	 OinEUjtlileeWTFt2w9kWJK45Frh3Pr4/UfLFtCkWhHrnyUWt3M8EQXWhFRlJk/Owp7px
	 8opX4Qi15qjgUT05Y2XV0T8IETJe+JJomx57GZdjo5lSVG6OHNMM/2Luogrd1NYzwoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798288990;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:In-Reply-To:References:
	 Date:Message-ID:X-Mailer:X-ClientProxiedBy:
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
	bh=3kmAGkbLw6sD4mYAkOUvyZEtrqeFq9nNyKepo4t0sPE=;
	b=m7vMMarNT2vddNGc0idmmJKVJ3t8x4Fm/SE/g/jRhIszzMLsbdzyXAR/nDY9gPiCj8NN
	 s1bbi1FWPYrmZIw1CTKKVcDuYXfbII3xQAE8KmDsV6PWzJ7h/cXrc2gcuH6hoPjI5uVmq
	 JX7zb5+kVr89hI0Qmoq5aFQASnj5OL8p22ZY8pvNcBPQIMj6u2FiSR40MNQ8sn+EyQ59X
	 d6jhDrgqfJZPR04+CRQ9WTy8fBPVi0Q83/N+9dq3I7XqGNyhgFWXUnMSsLiINHFRZxh38
	 DAhCv1JOBI9nTqxiIHlUA6WEJKYTX/f8eNK7PDXjM4QMDHL4JzfbdYGlsHcsKxd+fiA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=XMOQhWZz;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798288990;
	bh=3kmAGkbLw6sD4mYAkOUvyZEtrqeFq9nNyKepo4t0sPE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rddnwh4TWbWuiClvGMxaLsfs1KjyBfvY/YcP4KsOWyUmAt+kJbhrzNSPRJjQiYCm1
	 BAqKyCIU4pe28r4lGd7rnUCkidRi9if/Sp4NmZP1hdAvKbPv2mVZ7hPZhTEEmMHk88
	 gN4CUcfTI8j8eh0THqMQr4bKauU/pGCOGUhE4xPZllwEMR3nzE/549AZl/o5nofIe5
	 4+YJuuslX6hZMGdzmLncnCqnT6zeSbDit9GMdY2qDjLHO+c8LAFUzZBLKvM/TdhbZ3
	 mzZ4Ng7xZ9sRKBkJUlxVPI+GYFh4rtI/dj5Y8Jm+TZArjvBEnPsVZrrVU2OccXbwuM
	 w1MgX66dSg/7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 48DAF80BE9;
	Sat, 26 Dec 2026 12:43:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 700EAD3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:43:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 61DB480BE9
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:43:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N3oPaTREhZtA for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 12:43:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8C1BF80AD0
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40e::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40e::;
 helo=meupr01cu001.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=XMOQhWZz
Received: from MEUPR01CU001.outbound.protection.outlook.com
 (mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40e::])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8C1BF80AD0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EjUZNoNvm/vLg35AUc8yR5jBMiDMbHWv4UpKrEM+6KA=;
 b=XMOQhWZzIF9p/WPCIyoiFihWV1jyujz3rXjdyxJSZg4jzmTUG0FT5B7TjOyeYRnmHnH39eOJUuwa12iUFZegTqugVSJy1NA+kAYJw9Z34Jw7yCfjX7LELhf9LMRVLzFDA6WtYmK3poeXIymahdFFsmxgGk8Wty5aupeEhlyObBxeZ3q7bBJpt/MIuS1DIb8nXneni0T3NUd5a9O4WgHgsFDRXvaIDNWhRS+lM5gSrd8ohfHbUJkVHTJJRrGziVpAh/1s+6keRfFk2oL54FnXoDihaQzMnvMpdGhh+S4QpqXx6OsaSpcqjxfgQBwIiSxT26FclP8gelb+Sk92coFjew==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SYYP300MB698734.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:404::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sat, 26 Dec
 2026 12:43:00 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 12:43:00 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Fengwei Tan <tfx2001@outlook.com>, buildroot@buildroot.org
In-Reply-To: <ay-mr1UVEZ5n5dBf@windsurf>
References: <MEUP300MB004551B2B72E7CFDBCA5E8FBB524A@MEUP300MB0045.AUSP300.PROD.OUTLOOK.COM>
 <ay-mr1UVEZ5n5dBf@windsurf>
Date: Sat, 26 Dec 2026 20:42:55 +0800
Message-ID: <SY8P300MB0041A4681118A1105F884D85B524A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TP0P295CA0017.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:5::11) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <179828897575.25990.3762684623545307598.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SYYP300MB698734:EE_
X-MS-Office365-Filtering-Correlation-Id: d9bf01d3-d19d-4afe-ea21-08df634dc678
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|6090799003|19110799012|8060799015|51005399006|261223233016899003|5072599009|23021999003|15080799012|22091999003|24121999003|24021099003|41001999006|25010399006|260925184616899003|3412199025|440099028|26104999009|40105399003|26121999007|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?T1E5VlhOSWpXUmlERG9HL2JGUzByUUcvNTI2K2NYazVXaXd2WG1YYXdSNUM0?=
 =?utf-8?B?NFpHcCtEdzFBMGducDVZVFNOeWVIazVUc1JQaVVkeFlHMTI0d0Nnb3g4dGp6?=
 =?utf-8?B?YlNMTC9OT2p3VGVpYlMzZmRpTk9vUm10ZU5RZDM1QmphVmx1ZjJ0WUpXWGFa?=
 =?utf-8?B?UU5iYlZGeVZMWTlzSUlCT0s2cEc4ck5UaVFHcUwvVW5OMENhaWlHQXBOV0Vu?=
 =?utf-8?B?V1VOVkE5Sk5zY3F0MzFtNGY2RjFiVnZudnlsL0dJRHhKaVNvbnBXc2swYTJk?=
 =?utf-8?B?ZDBYTmk0dlZodjhjblBMSVNidmdOK1RHSFMwdDVuU0ZOVFgxaENqOHpPN29W?=
 =?utf-8?B?ZEhLU294V3dYZU1BQmtBZmFLd1Y1Y1J6L1BkRWJiWDJwQm1IeVpuZzZ6MVpi?=
 =?utf-8?B?aEVYVFVNMU50aFZZMXlhTExoOW40VER3amlFRFA2TUVtbWx1LzlTakVpWlk3?=
 =?utf-8?B?ZjVIamNQMmpmZHdGTHVTNU1JZDdiS0xhbktOc1lnOHlkQkNlWnp0WUwrUGdU?=
 =?utf-8?B?S0YrakpoY3duUEZaNll6UTlhUDRESE8xTTFXL2k0YjN1N2RZZEZBbXg5RWVX?=
 =?utf-8?B?dXEwbE9FVjJXQ3BZam1UbHkwNHdvTGJZMU9TQTFVRzdaMFZHR1R1NERrZEdO?=
 =?utf-8?B?aXZlYkRKak83anlXZHpFOFhNeWxKdHkxWUg4ck5LOUQvMWZlZjNENkpwZW9B?=
 =?utf-8?B?WDlRVjdmY0cxSitYMTNqYXQzNUJoTzNRbGd4aHVuMExSKzNjb05mWmNlei9L?=
 =?utf-8?B?TFpKbmRlYzh5VGlYMndUYURuQytoOUVnSU1yZ1RlMzV0TzBlQ25DWXlGcDBh?=
 =?utf-8?B?cXNsdEkrd1VHQm9KYS9UQ1dGcGVDNGViTzZkOTFXaDhQUXFMQjNkWUdsMEty?=
 =?utf-8?B?QjI5UEdxelAzeXJtazg2akZnYlZrTTc3MDBiRC9sZ1J2akhENjlESndyMWQy?=
 =?utf-8?B?Q3IxWlNIVUs3eXlubC9uTnEyZ08zb05WZERWSlNOKytkdHJ4QTdRMldtbm9m?=
 =?utf-8?B?Sml3RGtPYWxGMTBxcnZObHBDaTNDSlZnVSs0SlRLaG5ZT2xmUkVlSVJhSHBG?=
 =?utf-8?B?YzN3V3lBTkVlbGo3eWZYdnlDQnlrWXRxby8yN25NVjN2Z2RyNFNDT0U3WUVv?=
 =?utf-8?B?TGJpK0VPbFg4UEhlNGh4U3dIdDU2dXJuU21nenJCWU50MmM1cW52OTkvR3Q0?=
 =?utf-8?B?QW5DMXJCdStRU0hRN1JQZ0doVTBzU2U1UndCcjJwWnlwbDh4TWRXUHNuY1JR?=
 =?utf-8?B?elR4NWh0eWx2NzZJcWwrT1NCSG8xa1d4UU1JZERkSWozU3hTYWJKSE5SUWtp?=
 =?utf-8?B?SlFPSG82R1FtNzc4QTIyOFhCOFV2cXFkTEpITExrY1UzYktQMW56dzR2aHB2?=
 =?utf-8?B?dC9vbXAraGNOTU9nRkg3V0hPVVl2UnJBSnRhT3ozUzFhcHVPMDdFYVZreVJy?=
 =?utf-8?B?RHNmUmN1NDY1cmpzcW1mc3dldXhTS0NkN09yT3lxTTN4ZFJKWWlmU1ZpQUlh?=
 =?utf-8?Q?ow+TKP1BS6a460TUeg+iHC6A05T?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?blA1VTlVR2dueSt0ZngybDAyVytLbzBnaXNnR08rdDg3dEJWUUZ0UGVESTBG?=
 =?utf-8?B?ZkQ0NnJiRXRwaGRLREwvZUx5ck4rWWVhUDVpRVFTanJKOTlDQ2xmb1VuN3hX?=
 =?utf-8?B?d056UUZIMmRvMGVvb0FQbEdoMnNublF0WGpCbWNjK3dISGttQUVzaGtScVpp?=
 =?utf-8?B?aTV2SklQZkJSeGc3cmUxOWp0M1IyODNLcStXeTl3QXg2S2FyMkF0dzhlbUx4?=
 =?utf-8?B?R0lTNzJVdlNndEx2N0xzOU1kOXZHZ0szUUNFQXFvYmFrUUtYbzg0ZnpVNit5?=
 =?utf-8?B?RWJqT1RJdmE2UW5aYWg5RGZqNStjbHc3cjczK1Vtbjg0TENXTmhrNFduOTVP?=
 =?utf-8?B?ekxFZEJmWUdLcWg3SDhoQzNvd3phNjNKME9rdWNXMFhRcVBYTURKTGM4c2dI?=
 =?utf-8?B?YzV3Vk1KQ0NWSVcwTUVpZTBUZFlHZVkreEVEblFQVEhqZmpId0tpTnBtRUJp?=
 =?utf-8?B?TFJBK2gyNENHeXhvMGI4TTlQN05uSC9lcDA5NmtmeU81S0VjMUszbnREYnVy?=
 =?utf-8?B?UmhHWVpEVkFWNklqZVI3dG5iRHllMnlEd01hYzM0dzdwcVg1R2xYRWFLQlhE?=
 =?utf-8?B?czlEMkxwYkhRdFZjV1N1ZTNvdENFZGRROThhbEJ5TGdpT2NBNVplcHFPODZv?=
 =?utf-8?B?SFlDbEw1S3VSVmRaWURGU1h2djRwOTBCYlRwVzY3akVQQnkxdndreU1VV2wr?=
 =?utf-8?B?VWYxZyszdW9kcTZDUk1Sc2R5VUIvRUhZS3VyRkpZeEphYnEveGN0eEN1enl2?=
 =?utf-8?B?RnplTFg0cmdvbkFzSEsrV3Rjd1dGWFdOdVRxQ0RIendINFVnMHR3MGRhbUhD?=
 =?utf-8?B?eTNWZUNaRlM2OWEvL0FtMzlzOUY2NzBmcXlhZkJtcjRjbFFMMkhnRmYyR2dw?=
 =?utf-8?B?SmNjcEFydXViNVoxL2dkSGxmcTJiRzI3ZmNMeEtkOEEvMVQyZGJJcW5TdHE4?=
 =?utf-8?B?RjAwZnpxVjgybEUrZjJ2QTJpYzBZTUpsQUFrWlpjTmZpYXFJWDF6MnhTUzZ2?=
 =?utf-8?B?NFJGOENWZnVmWlpJa1VvRzB2MTUzME1JSTVQc3psbEZ0TFIySUp1aXAzMzFr?=
 =?utf-8?B?dHJDY24yeFhaVkFMT2xTV1BjYWZKTEgzWGpWTVRWRjFJbDVQWWJkMFdNaDRJ?=
 =?utf-8?B?cTRIMStiKzZHaktSY01OdE9vL3FMTnNOSlU3V2ZYSmVpQXBaNFQ1d0FPU1B5?=
 =?utf-8?B?QmxtbVNnMWlsbXFpNDlVZHdUM1h2Q0NiK3NnQkovUXQrSXlUQ2dPRm12RzFZ?=
 =?utf-8?B?V2ppNTFDWmU3b2hkSDFtSWtaYWc1VnJ6ckRCZWNVb2QrcjIyNGkvQStHa1Mv?=
 =?utf-8?B?bWx0SDJxcUhHcityNDEwVDBCQXR0UTR3K3ZjcXJybGdqcU9SZFRUWFFSOFIv?=
 =?utf-8?B?Y0J5Lzc2dzBPSWR1c2I3T0N5NFdhSk5iTW9ISERLU3FpeTU3UlhCOWNlTG5i?=
 =?utf-8?B?Z24rTytkUWJUZ0lIVzM3ZE13bkVrbDVDS29JTjAwMEJGK3VsaGg1ckhkaFZS?=
 =?utf-8?B?VStJcDNRN1M1UUM5TG50QlFZUUoxelJsV1VibWJWS1NJb1BBbnBMSWFyZW5G?=
 =?utf-8?B?R0labDc1QTRKbGY0OFRYcW90aTN5M2dCdW1nalJhSFI1ZVRkQzFVRTJOeFI0?=
 =?utf-8?B?UnVnaDJnNTRiOVFFMGNSdzZrY1A2RmhBQjdBSitHQ2ExUjRoRUtEL3FGSDZo?=
 =?utf-8?B?bXU5dXY0djJxOUJNV0thNHU3QlBRdDZTL0xBN3FodUFHQVdoVDMwSC9YdTV5?=
 =?utf-8?B?aW5BbFlXY0QzcXBSUEg2UDRyU3N6elFvSmJqbTc5bHNkaEZsbDVqSDFDR0NY?=
 =?utf-8?Q?eLvfWRHQDpLkoBXqY7zgYTOGLanD8r0Owvg5w=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9bf01d3-d19d-4afe-ea21-08df634dc678
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 12:43:00.5691 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SYYP300MB698734
Subject: Re: [Buildroot] [PATCH] DEVELOPERS: add Fengwei Tan for gstreamer1
 packages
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On 2026-12-26 12:37 +0100, Thomas Petazzoni via buildroot wrote:
> > diff --git a/DEVELOPERS b/DEVELOPERS
> > index 01880d8b29..591eec1db7 100644
> > --- a/DEVELOPERS
> > +++ b/DEVELOPERS
> > @@ -1151,6 +1151,16 @@ F:	package/python-pymodbus/
> >
> >  N:	Fengwei Tan <tfx2001@outlook.com>
> >  F:	package/btop/
> > +F:	package/gstreamer1/gst1-devtools/
> > +F:	package/gstreamer1/gst1-libav/
> > +F:	package/gstreamer1/gst1-plugins-bad/
> > +F:	package/gstreamer1/gst1-plugins-base/
> > +F:	package/gstreamer1/gst1-plugins-good/
> > +F:	package/gstreamer1/gst1-plugins-ugly/
> > +F:	package/gstreamer1/gst1-python/
> > +F:	package/gstreamer1/gst1-rtsp-server/
> > +F:	package/gstreamer1/gstreamer1/
> > +F:	package/gstreamer1/gstreamer1-editing-services/
>
> Any reason to not use just:
>
> F:  package/gstreamer1/
>
> Is it because some of the packages in package/gstreamer1/ you're not
> interested in maintaining, or because you didn't know that using
> package/gstreamer1/ was possible?

I saw that some packages under package/gstreamer1/ are already
maintained by others, so I did not use the directory-wide pattern.

After checking, I found that duplicate patterns are allowed in the
DEVELOPERS file. Following your suggestion, I sent a v2 covering all
packages under package/gstreamer1/.

I also noticed that some of them are outdated and I will help bump them
to the latest versions.

Thanks,
Fengwei Tan

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
