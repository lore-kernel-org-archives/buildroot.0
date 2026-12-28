Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E328606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IkpQdzRc;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=sGkbxIQV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6929380AE7;
	Mon, 28 Dec 2026 09:35:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mRLwbALKgE9f; Mon, 28 Dec 2026 09:35:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A715080B4C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798450536;
	b=nPOwhI3kd1l8WYml3whcKb7dPqVqKW2NY4IArLBobq3VTtHbyPaF9kmszT89PWS4Cyl3
	 yw/j6XsoUhg9Gm15Ds/vGnlcSDr4tXHIrBahpX9kuhzURImcyHDeTly2/5jdZuA8h8Cg3
	 IhWTFKwj/g7If+HnIGNELkJRIHci+jB6u9TC2g2ulEtNL8h8Zd+5aCnoNx+x0RTCkD3yQ
	 olIlYbz53Dw4z8gpVua4fK7oEFRAvb7m0fYAuA046cymwrJKSka6u53oLKAXhJ+t0S9yQ
	 aQ9xLEP2mt9DFD/uAP5TU/78eTA8o3VxJKwdSHKvXmfw6ad5vxhS6x59EcPE0Yoij0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798450536;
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
	bh=hgviqD5F1Uxxa6PpBNfv5KXVFhNZ1ffqUdSVGp9LzRo=;
	b=qHIMy/aCFnRFF20uZVBpMhsIJN5rD9NSdMDtjxrfW1TmTcGgL3R0W692K+o4dBrhZlSS
	 K6sOlWa28N84DfgAtiRtAK9Z4e3naslJBNKt6yj/B1aFpG3y7rJlj1Jsp9ZakwezLhOLu
	 nZLi0a7bu42kLEjt6w77Oc8W9xxGInXe9f5u+MSng+0qbj59Ioiut/K49XcLQqzRj61vh
	 NN87peCEAVK9dL8eLKtbJ6NDUcz4y5NhBn0CKUs7bgZxIJ7LHqZBple/piFqilfQ2ZZ+y
	 vG8jm465ngiamCcJFPY/WCJ3ovFb7Um5I8lSZiXlByLRC6pEKvvuEpgoe/ZxhDjPQ3Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798450536;
	bh=hgviqD5F1Uxxa6PpBNfv5KXVFhNZ1ffqUdSVGp9LzRo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IkpQdzRckojUmUw0i1/7eXStcYppCrnVo2c8NB/63QOQvw0NWeeKm0qg+xQ7CE6zS
	 /sUeozH8Qkb4OI+bRIJOSt/MUZBsFxWmW+PYbfhtMGvOmZoFoHqB8rfbkMvz11HZt8
	 gtxv+QPQysux5gz0wBMaZWBQ5+1K1/q8BoEpRIi5/DIcffhv8UW35u5z9qljURzuKX
	 VfJGi7eAMsIF3rwcWISNByh8k3v2eoJOG0NUSdWQDyCFggOocL6br5SUFx6b/saZEB
	 LDnMGq7ITw9/GdE2MsCF+doNtT2tYZ0M5Iql/iQTYfQGeVB34jTVqJOGSHHn8Bi51E
	 8SmIU1t1FmATw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A715080B4C;
	Mon, 28 Dec 2026 09:35:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id AEB1D49E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:35:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 94A324008D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:35:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y-fOC0mzsLJ1 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:35:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9D51E400CE
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40e::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40e::;
 helo=meupr01cu001.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=sGkbxIQV
Received: from MEUPR01CU001.outbound.protection.outlook.com
 (mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40e::])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9D51E400CE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:35:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WgUEqQU8vOqoS7Zo6wvAEb20bb4qH/U5qQ9qSFgxZq0=;
 b=sGkbxIQVfaMOFkbWTFaI2x4i2kcoMa/qsJe2H7vdCRa+1/IjWegrhMLCTiCH0ihJtlwU69tmALgDiEZwwOW5KVRd7bK2Dnw8STOFIMWNWaUnljlNda03sshRH5hCD2Jig4Z8TgVHjRXynYLuY/NPBM8KnjENqcolJuB7X1T12vN5mvHCRPyDCba+2SRf6d2nmtjmy8A0BMgyt1bau77KJzOtiiy7hejjfi5BThrBDj5osSBh8y2KlsGgAcwcEZHnnVVGtd308XxpNI7UGRANuYWtDEK7p6O1Xim7Z5oIQOxwm0GQdwHPAFgC3lrIm1F0HU78y1oHSks9pH9Yvx5MeA==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0748.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:297::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 09:35:24 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 09:35:24 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Chris Packham <judge.packham@gmail.com>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Fengwei Tan <tfx2001@outlook.com>
Date: Mon, 28 Dec 2026 17:34:32 +0800
Message-ID: <SY8P300MB0041459487E3225543BFAAF1B522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <SY8P300MB00412DD422D8BD36E975CD4BB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
References: <SY8P300MB00412DD422D8BD36E975CD4BB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-ClientProxiedBy: TP0P295CA0015.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::13) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261228-bump-gst-shark-v1-2-3d82c07dfd14@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0748:EE_
X-MS-Office365-Filtering-Correlation-Id: d90e4131-945b-44ed-a0b2-08df64c5e635
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|15080799012|23021999003|24121999003|22091999003|6090799003|261223233016899003|24021099003|51005399006|41001999006|5072599009|260925184616899003|19110799012|25010399006|8060799015|26121999007|440099028|3412199025|4302099013|26104999009|10035399007|1602099012|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?R0FNNi9qNGYxdlNuN1U1S2JIdTRwRitaWFRRa2VTam5CTEdjcWp2aDU4dFJJ?=
 =?utf-8?B?SmVNN2JQc2R6cWpScmhTNnZWcENqcGZrTnVLTk1MRE9hTkUraktZaW9WSVR2?=
 =?utf-8?B?Ukc0bjd1c0NpL05qSi9MdlN1UGRhbXlFZW5JZjlZSWdKSTFYbUJJZDU4TjBM?=
 =?utf-8?B?V21ieWY5ME1PWFBRR3VlZTNWQkVoMVdpUXBKV1hxazQ4TU0rYWwzVGVsNW05?=
 =?utf-8?B?ZzJmQmh6T2svaStUQjR5M3Q0Q1g3cDlmd3A1TjlReVl2Sk9DYkVKTk04K1pv?=
 =?utf-8?B?Q2h0dStoNVVIMyszVDNGeTBRL2JvQ3lzQ2R5c1RYQ1NHTDRSdTNUbW0rN3lk?=
 =?utf-8?B?Y09GeGlJNjhia0pwWVM4R0Z2bFdOY1dJTEhBSUQzak5WQVFOZnZDMGhHUzYy?=
 =?utf-8?B?aDZuNVZsR2s3cy82dm1tVjljMTNOdFBZOWwza1N5em9vRkM2dGhjUUtuTWNF?=
 =?utf-8?B?MlZKUW1lRkZrazY1QktUMEFPbWpZUS9YRzM4WXhseFg0a3JlMHgxZTVSTERt?=
 =?utf-8?B?KzNsOUtrOEtiUW9wMlBiejNZNXp2UnFYemd1ZHpzT082b0tYd0Y2WnloZEJi?=
 =?utf-8?B?NHpYNjEyUTNEaWQ5TXEwOEFVZ0tpVTdPOEtxWThqL1pHWSsxYkhORHNoSlNa?=
 =?utf-8?B?YW16aWoxR3BuQnhKSW9yWUk2NlhQait5NmxvNGlDTXIvN2poTEZISzdlQjYv?=
 =?utf-8?B?NkhIM1lpVDlpcEZVR2FGYi96bk00MzlCNm9IZXgxdmUvSHUyaEpCN29LUTJn?=
 =?utf-8?B?WHlyamROMm9tVzEzcXhHRDRNaG01UXMyR1RtQ1ZIWmNtM21BYXdvaDkrS2dv?=
 =?utf-8?B?ZWZkTjlLZUVwSldUOWVLKzM2cE0wNE53eXJhTnlWeWtUcm1rdUhSeWx3ZlJN?=
 =?utf-8?B?Y2tsdm1LaVZzdXdPb0FnNkowMU0vdDBteXpwMjNBSDZtNmdhTlQ5Mk9YOTFH?=
 =?utf-8?B?T05Pang0SVFITnNKREttamxzSjVTcld0M1dKSnA5SllaRGNqR295WGI5WDRZ?=
 =?utf-8?B?VTAzaytwV1I5MFh4Sjl5d1hMby8rSzgzckFSUVNaS0tvbTBVclg2ZW1RdHZT?=
 =?utf-8?B?b3F0K045cnR2dkg5azRoc2gvZ3NXeUNIT3hkWk9UVXU0cW0rUXFzNjQ1dnFE?=
 =?utf-8?B?V3ZWTVROSXcrMFdadnMwQit1cWFxUUI2SHAvdURoU1NiNEErVWtmZVhIQ0FI?=
 =?utf-8?B?Z1hYNUViRUk4S0Jab05za3Z0ejZ1UnBRTnFSNGhDcjc2OE1GRm9aYVp1Mm5Z?=
 =?utf-8?B?UUtadE12WGhVcVdpVWNEYjZDT2VLUC82RjNhMVNwVHkrYlRsdzEzV0tLK1N1?=
 =?utf-8?B?WnNhVVZHZnd0WFBBaXNZTjIxZmo2UGs5N2xQVllxenovK0hpSTVSK2NqT3lC?=
 =?utf-8?B?d25OWWZYYzNIRGw4WkJWckVVczR1NXROWjBDZ0ZaQkRNQ2tLNEZWUENmNjFa?=
 =?utf-8?B?bWVnS3ErSGFGWkp6RlB5L1cvd3c3TVFieWFVUkU4SS9idDFFTWJUSU9rNHIy?=
 =?utf-8?B?STVJSXpCNTlCeC9YNTlYV3hZdzZqbDd6TWxCZEZDZThhczJnZEdhVCtpSm1C?=
 =?utf-8?Q?5kbpHrD/ajbv473DmVAP6BKS0=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VnBaUUZMRjZRd25RazdBNGJ2ZGh3dDZsbksyOXFOR0FtaW8vcXY1TmZXd0Zw?=
 =?utf-8?B?cFVqM3RWTWpWdmg0ZlZBaGlCLzBKbFE5Qmw1TXlkcWpQblFsRFRVaEd6OUh5?=
 =?utf-8?B?ejV2bmluUENBWHZUZ1lVaUJkSjhzWVFSOXVYMnk0NDBtUG9QeGd3TkZOQ2w0?=
 =?utf-8?B?YTdiUnl5WEpoQ0grN1R3S0p2UTZFMW1VeEd1NFFUUXQ0QStFNFJONFRsS1RG?=
 =?utf-8?B?TlNaU2lUR1lXRlJLVUhRM3JMMkpHWVh1L2taZDlaVW04bG95WXBPZUlFUFlG?=
 =?utf-8?B?UW9tQmxISDZKWU04bVE5MlNvSERyS0h1ZnR0UFFKdGlqNzEyVDRXa2JJTk4y?=
 =?utf-8?B?enRhUEtHb2c2YjBGS2h3ZFByUjM3cERacEQzRHl5Z1lETXBpeVJGMHZMczQv?=
 =?utf-8?B?bENXSmRZbXY4dkw5d3pUWStReVZ0QS9wM0hkMmNpTFYwakhJTGxwa1E0TXdk?=
 =?utf-8?B?WFhnVWxGSkQ3WjJtZ2VXeFoxS0JEenJNYW5VcEp5WXg4dXQ0T0QyeXQ5Rzk3?=
 =?utf-8?B?a3ZGbzZKazJaVWE2RUdrYTdpaFNmL2k1WUI2cnNhUWIxbGJGdWw3REs5Yklk?=
 =?utf-8?B?N2VnY0dKU0dGM2ZZaElwcGYvTk4wY0N2RnZCTkJvZ3RJYjBMdE4wdjFpUWVm?=
 =?utf-8?B?dE9aL0RrSzdZRGNSK0hUdFBsUkhUb0dZc2NEbEErRlVkM2cyM1ZHMjVITnFI?=
 =?utf-8?B?NjFteXJDZ3BWdnMrWkFEYlY3cEJ2TlBnK0k3UkMvRjgxZmgzM3kzTWRLYmRP?=
 =?utf-8?B?V2F2cTAxVXB1Vys4ZjA0ZWtJQmdGdEZ3VHh2WE5UQ2pnTzJEaVhrYW8vZmVH?=
 =?utf-8?B?KzhvaWREMkVuZ1QvSUVKeFN4b25tMFV5THpNck50aEhYbHY1cGhxQk5IdHJM?=
 =?utf-8?B?VUxDY0dDYndUUjlkU1cxanBuckdYaDVENDZlUE1sS01hQ1ZNcDVEdXdYUG1F?=
 =?utf-8?B?QjVpN0FDbWZXdGxLQStaSkxCRGhOWDFuTURzUEtxK0N2aDhUbHIzeGxYMmRW?=
 =?utf-8?B?TUNaSThnTitJbUVsL2taZWN2cVgxUFVibyt2RDc1S0RmYjZrSnFWQWxDaGZs?=
 =?utf-8?B?ZFV4aDQyNGV1RUgvREFNSy9RV3B2L1hEUVVCckNzV0RtYnB1L01ZRkdxeDFi?=
 =?utf-8?B?TTlvQVBNM21xa2doRVp4czF6bmRqY2MyVS95S28vd3dBWlpRSkdwcHQ2M2ln?=
 =?utf-8?B?Rm1zUE1mMml3ekdwbUF1Z3FvOUJTM1dQZFppRjg5UTgvTnAwWEZHU2lIQ21B?=
 =?utf-8?B?aVRTOExJNUE2RXErT0ZoK1ZKNUhJUGt2bkJwR2ltYTV0NXhVNDM1Zm1iV0k0?=
 =?utf-8?B?bGFUeWgvVGhpVGd3RjUycUtTNExwbXFwcnByYXdxNXFRWWxLL25UYVJCcjNM?=
 =?utf-8?B?RjNpZ1VQcnZFWURGbEI4MjRsSDBBR1ZFb1JuODQ3ZVhMTXhEaGF1ejlpMkky?=
 =?utf-8?B?V3pEYi93Vm01UjJaV1VmRWtzRkJ6ZU1HNnUxSUVhNHprS3k0R2hoR0p6Vkhs?=
 =?utf-8?B?d3lFcDY1WE4rYzZuOWwwbXMyanZBT09UaFlTVTJ3UjlNRDRSdVhjVllFeXNC?=
 =?utf-8?B?TlJJcDlLUk5tYWE1a09IYlQxVzIwZnY2RlJ6K3VINTJlU2JvK1JFcFJ6czF1?=
 =?utf-8?B?UlNQWlZFcGRDU0ZXd1ZRbGxRRENyVEJjdi9ublUzeUZqVFlmL3pHSHF4dXhw?=
 =?utf-8?B?Mlh4MS82Z0NrS0lGc056NkFiSGRHVXRLOW9HSDNYSEN0THdHQ3d0alQ4V1dW?=
 =?utf-8?B?MWg1aE10T0pwZ3hMak4xTWxCYXlkdHpZcVV0T3hZeXgrbjdEVnZOTnJuYlBi?=
 =?utf-8?Q?PWGaeBC6glT6vcCZiU8u1ECHtymNKBkGhLmfM=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d90e4131-945b-44ed-a0b2-08df64c5e635
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:35:24.5070 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0748
Subject: [Buildroot] [PATCH 2/2] package/gstreamer1/gst1-shark: bump to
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
