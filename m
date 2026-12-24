Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C638606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 17:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZgZ0+2sN;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=m9JuengK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E110780E4A;
	Thu, 24 Dec 2026 17:15:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kcyo1_XBQEM0; Thu, 24 Dec 2026 17:15:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D2DF880E86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798132530;
	b=J0NBrv+y73OIT25w6Gzmq1ogHrxD+A9KgSHRmqYKO8cuk/DC4llawzsijOZpNSFcXZjH
	 VY/qInOqvMmD0I7/BVNJs0LOU/AjLdhB5D2xE0hzIjxtsS3v3yJYOUX4pkHrn8hvJui88
	 LQA+BfSfijNQCgvrxmFH483Ckz+DXr0N4PKgZXRibuiEnku2XYt6eLg8g645oTOeOHMwP
	 dOwH9t4C8uHMgg6rsYPlu0dvLDWlH0aYsw+BeRVsrUEpkU497JWFGi55NoVnwNGALm1FX
	 /GpTrXoWsbB7V7a+6fweD6HB/DomwDh5m9N+aLYFVEFKGDR9UdqZRBCIEQcv8Ow7H2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798132530;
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
	bh=9uQHsflybdSjSWjy5mbmUH50yGoF7Epk5vifF3yX55U=;
	b=mvDXlmQp1uRvGjcD9LiljIZCAqElkCGd7YnSm82AVYGkkopwmOryMs8IA8RcBZi7yKBu
	 cUepYy7msY1px9MH7O0zdybdwDG8UiD7GGtsoXWuNJE0E+aItsM3uqyXfU0OjOHru2unj
	 niKkdME/PFfnj99DdebY5AwOrh7hzcsIGfXhceYFC94+A0ERybCN/cK2akTvz+pbowFPR
	 5uNBbeFC764TNo3m/3FIsIf1y5qHfsc253kL2YE8V1Ua1rV8quqQ1q53uZ/OBvDDqigcr
	 WWGRgvKEvMxbIILyx42rSoAA7bwQnjxXgOOYz06cLDaU156A0QvWPpzR68CzD+4Kf6Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=m9JuengK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798132529;
	bh=9uQHsflybdSjSWjy5mbmUH50yGoF7Epk5vifF3yX55U=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZgZ0+2sNpdrhp0e9TqPO4ml6+I0ftdHr0Lkdhwgbdeyxp3eaT2uQeH/44eti1GAzv
	 V2uKzVWnUV+SB1QeRPvx1Wh1Ne8ZTIo66Vyhb78Ly3MuGZO6NgqjzlgtZPmG1BC78L
	 t3NlpJRIK5DuWgd+D2mQWP2+E7bZiepztleAUv2nq36q+VBdK5So/41EL5fGMtN673
	 qM85G8dIvvNzqqrALcuIFyKCFV80reiZFqNJBQAuWLbG7AETreCdcUjMr7Z6BhcVVk
	 KbZ0TQrB8/oPzDQ0Wo2K02c4dPKbeNhn6f7MwNGS5392pC9J2kQn0gUSmnLsyMjlzx
	 C5J1zEQRQQBfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D2DF880E86;
	Thu, 24 Dec 2026 17:15:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 31780389
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 03C9A80E31
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tFs5lfs5bX7R for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 17:15:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6874B80DEA
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40e::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40e::;
 helo=meupr01cu001.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=m9JuengK
Received: from MEUPR01CU001.outbound.protection.outlook.com
 (mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40e::])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6874B80DEA
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lxhj4YktIpc08NtLOWCg+MfcfZpb28Dg8BHNXdgfokU=;
 b=m9JuengKSmf9dWK0LOWFAyApy3y/Pc6EUpPPLSw+a2iErLyIMxndndnUNqWFcAyD+R4nIIQE7B3OPT9L0ExplnAfq/Pnd1jMZV5Q1qDOmaVJWon5CbL/hz48Nbam8j7XhSijqjKP59Pvwfp0DS+FeR0ZSZem57kgxklWzuZfBKRcgEMFMLhGOxN6m2odyDPMjnNtud4ZaoK0NUc7Xa563n6BaylzdDecIQRffGj29DLUsVdQtAfzgK+VT8C99ARujpLM855GTiV9M7FbS0pyDbsTchOxjiy5QJvtClBNA9I+ynf6sIwT6o6gAm83sfOnTuSxRpb5CrZixgWEmQtBBg==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0679.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:292::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.13; Thu, 24 Dec 2026 17:15:18 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 17:15:18 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Fengwei Tan <tfx2001@outlook.com>
Date: Fri, 25 Dec 2026 01:12:02 +0800
Message-ID: <SY8P300MB0041F886518E08BE091657F6B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
References: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-ClientProxiedBy: TP0P295CA0008.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::20) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261225-gstreamer-1-28-10-v1-5-cce02d1837f7@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0679:EE_
X-MS-Office365-Filtering-Correlation-Id: f837e535-8575-45e3-1b9a-08df61e17ba1
X-MS-Exchange-SLBlob-MailProps: YfhX3sd/0TWTq462A1ci1xfPBdi3ebdljHL0URkizac+dPrPnCCxPZFv2kCuTbfLelTrESCBhDOtbj/mkHe/7oImkX9M6eLxo6FN1ynNu79NojWJNmDEDiHibyKPi5OCpNb+hRBMQviyJ2yXhXtt5whPgisH0XJDOeLnawqlBWjt45Ob7e7JBFIWucoIkTW+FFkHFPAOyZ6wrsndT8w6jKknNzhE8uhA8maaF7mcR6aUg0LkppSemrm3FZp+/sZNW6TD87f+wUOYTwGPL+7h3EADiRVqrY/zhPf2KbcZe61olvX5X82d8P94xlbkVa8QWN6oty/hc63tkeyqWoZzO0mmANIQsFZhOJ0llX+uBc3M6pQ9I6nAdAT+tTPOxA5dSGJQAv0UO+4WO2vn+qQesIlB4CZW7g9+sSyPzlv4acBKJ1Mp52qV1xFKN7swZuwPmJgw5iX6nz25b3PSzgZ71ya8bOnZMEf3oox5juYoixGlO1CO07iirAvoWF67qumSrTMs5JNFVRPqHFxdqdje6vq2Wu2WeA9T9bCwU/sHeEZCbBzVyLzcfS2OT54WQQnYn1989i6TKjeZ1uLQZ1libyr4/ndedax5LZzMkAwXMb5rexYpsHC3mmwIATkpirLtiWwPMJFRcjY/ioE210gqq2YZ5aZStAPQ8nMxLOuRCPrO0QTnvGaKZZ1NJyFQ6Wb8zxkxjuOyoqLgLGy0c20DeXybIqfd7ELs/ClNyKwS2m9pVqvz7/0P3Van3vkSai7u0VAHIK7mqvKkA30RB5cztrBvhO0Nwm7uYkO2QwmxXOQ=
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|51005399006|19110799012|8060799015|25010399006|260925184616899003|41001999006|23021999003|5072599009|22091999003|24121999003|24021099003|15080799012|261223233016899003|6090799003|1602099012|40105399003|26121999007|440099028|3412199025|4302099013|26104999009|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?VFY5dWN3dDNvSng2clhKWGUraFBvQ2pqWTVQQzdDUzNNdXRjOXBiM1o0OEtn?=
 =?utf-8?B?RngvREJtNjNmREhuY2hlcU5RblppSTNORGFKa3lWZXcxek9GbHQ3YkRVVnBC?=
 =?utf-8?B?QnpwRHlvbVlVcTBmNjVBR2ZId1hCSUtpbjFWcUtDL0VRYXJLQ1lJTVRqSmhE?=
 =?utf-8?B?M0NlS1pKV0IrbjBjbmJ0K2lUSGdPSHNSY0NYcUh5WGxncEJ5VHZsRy9mT1c0?=
 =?utf-8?B?WUhDWDA2aFMrVzRpWEFTa2owQ3kzWWpjN1ZmSU1XZGZxS2xlVlR5a3BYd2Yr?=
 =?utf-8?B?azgvMFZPWUhucTUzMUlOQzR6aGdCZ2dFeDFaMG56QmlRQmUwbVI3SkFpVkJl?=
 =?utf-8?B?SkM2eWNTYnJ0Z202UGhtTFpkc1NrUEdLM0xzTUZGeklMamlyd1NtVEptVTlK?=
 =?utf-8?B?VGdFQkxPeXE2a2FjeUhWQUNPd0l6c0hKaW1pbEhtMlNhNkRVK2t3MnZUc01J?=
 =?utf-8?B?RkNIYWNPYjN3cWZIYTJOcXFWMmQvUWZncUhkd3BhbWZsVXhnVjlrazdqS1lT?=
 =?utf-8?B?VFBxUFc0Q3kzNUx1UlFuWU5FRzdZVnhnbW5NRWlKU1ZFdkJKMzlXQVNWc1Qv?=
 =?utf-8?B?UU9nK1F5elZnclNtSDNtWXJ3dmpxM3hDMjZNNGlzMFFqQ0g4ZktlajRKZFEy?=
 =?utf-8?B?MjBHWGRVQloyS2V6R0V0ZFdDbXRWeGZ6ckRrUmVIZmNqTkZManROTXo5cDly?=
 =?utf-8?B?Tlg5MDVYelFMOEw5d21adzdJRy8xRVIyQ1c4UFZIQUdqUGtnNXUyeDZXNEJz?=
 =?utf-8?B?a2R0U1U5dlk4Z2MvbVBLWWE5K0pMLzdFaGs4L092Ty9WVHgxdTlIaTJRMVZV?=
 =?utf-8?B?M1YvNlFVK1ZpeHpBNDcwMUZYRkYrRnhuOTVyazhySEV3MlpoZ0tyUmxFU3Zr?=
 =?utf-8?B?R1FQMWNYZlB4dUlGVlQrUWxvdjdJTjNDNzFadWVXSjVaZHhiaHdqZXg1ZEpY?=
 =?utf-8?B?QmpKS0JDaHN5a2V4RDltWTR1bG5mNDUrK0IzQ1FSZytLc0QwTFdpUW5jMHBD?=
 =?utf-8?B?WWI1RW1OTFYzeDVKQkpodUNncm4weUp3QkV1RVZTQk5QNWZhSmMvM3hocDl5?=
 =?utf-8?B?S1JxQlB0NFNGUUdpaVJBaGE5ZzRvalByY3E5cG5yTWVRaGpEeHJjRUluOFkr?=
 =?utf-8?B?ckpvUEdOVUxrYnhJVHRnS1EwK1RnNFNIQnI1TTM4STF2RlBubWFuRWNyRTFI?=
 =?utf-8?B?ZXZ0YnA2ekROSmdJWGJ4S2o5bDAwMWl5UGlGQkhMRUQzMXhZL2U1RTNJUnpM?=
 =?utf-8?B?VExTWHo1aXV3eVlnV0lQaDRJbGNnNVZGa1lQdlpDTi9nN2VjMHBodlZOamZI?=
 =?utf-8?B?b3JWZDdic2FOTlFuVUQrcjg1bHk1WGNTNHBYSC8yQmg1SGROTU1WaGJ5U0Nv?=
 =?utf-8?B?VURHWVNqT0cxcllYZlF2RTRzWlR3YVI4RFFoNnRCdHAvdGNFUTRzWDhlQmVX?=
 =?utf-8?B?a1NIWEJnUEduZklDbWVMUUNZN3JzLzJWc1huaDExN2pDMmhma1NKSGhhZ1Mv?=
 =?utf-8?B?eUNlSzhzYng0YWlQVUJZNnh4N0hZVXJWYzdoWTQ1amRxdnNOU3hETUVXU2Jh?=
 =?utf-8?B?Zmx4dz09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SWt3YUMrdHZzNUpvNkluY3JDeXVRVFJtdDJFdlduSWFDU3RzZzF3Qkd3dzFn?=
 =?utf-8?B?Q2F6NnJsYVJFcUh4NEowWFNxZERaWWlTeXlHWWZjeEJpc2lSczlYWFJmUjAz?=
 =?utf-8?B?UFc4UitrZWhMTGV1VDM1ZmswdThQVEVlTVFKdlpMQkNNU3VjbEI1SjBkem5C?=
 =?utf-8?B?U1dVSnhvdDdWUk5nbjN3UUNtK21HNGxHa3dMWTNHcm11VThOcGZ5TVViOFcy?=
 =?utf-8?B?NEROMktZUUcwQndLbGtuVlJ6a3d3dm9IQW1jdytOeTFvYjRDaHVMaGt5YUYy?=
 =?utf-8?B?Nlh2QklaQmVyc1QrT25nb0FEK2txNG5XTm50STUyU01kM1dLYktLcFIxZHE4?=
 =?utf-8?B?V0UvdlQzTVNBcE5KMTI2dW00OW5VR0JTSDBSQmczR2RUVE45SlpIMGpiMEdP?=
 =?utf-8?B?NlNVTFJkK1JLTzFuMVRnTVRWOG1SNWFuamtQQm5KTWd4cW1xWkVRSTdQemcw?=
 =?utf-8?B?Y1htcU9EN09WRlJSb09JbDBmeXNXOXU3M1kzNzNYb283UTFLOE5ZS3ZmRXY2?=
 =?utf-8?B?YUNNSmRWNlhvdXlyWWVPSGVteGNsdkRMWFJtcFY3RjhtMis4M2ptalRicWNm?=
 =?utf-8?B?cmx3dmt1SFB1RnZVMVV4UGpvODhoTlA3NEw4bG1JMHR0c1k5RUpRalBieWdO?=
 =?utf-8?B?emU5eU03WUJqWk9FMjN1bCtMeW92YmFVQ0dxdTVSYWRuYndWTTdUdHkyYmhC?=
 =?utf-8?B?TmtUTjJ3alkrOXd2NUxZRU9uYi9UU2d3T1dDaUF1Uk11ZFBmSWI2NDBVd1Fr?=
 =?utf-8?B?cGMxNUlEQ1BuWCtCbU12MktKVHlmTTlPVEFhS2kyZVFySGVKYVQrZzQwYk1v?=
 =?utf-8?B?MjJUS1Rja3dQVE5wdjMyR1hwUGtmazZ2VDZ0VjErL0ZnaW9PUXpiWGlLUFdu?=
 =?utf-8?B?TzZJQnJLNFppcVM2MW9FQmJnbXk3ZmIrMi9hdzlpMFFWMlJJVEpUNjNHQlhZ?=
 =?utf-8?B?bUdpNEFSQlBlaXdXb3B5bC84ckZxQ3p3VElLRjg4R3pLS3JXTjkvN3hvZkRh?=
 =?utf-8?B?cllMRnI0UzZvL3diSXAxRDhkM25iUE9CS1lZYy9rNk9INW41WGJDN0tqckRh?=
 =?utf-8?B?THo1UUU4L09oeDR4N013bWFmbnBVS2JvMjR6OW9sSWczOGF2QmlRclNMQUlj?=
 =?utf-8?B?OWk1Vjh5bUdiU2ZIaGVRTGNiV0dVa2w2SHFoYXJXN1JQQnhDMzhDYmpSQnZp?=
 =?utf-8?B?TXJ0bkNDQ3Urc050MVp1WFhNZzA3TG1jd0pKVVZvcHRZZkkwaGx3bnFZdUkx?=
 =?utf-8?B?endKUDNGcitPY00xRE1NWUl1Zm9JVjZSOE10NXRsSUJSTzdVTGFUV21SeWQ3?=
 =?utf-8?B?ODk2OGg5Q3NmbFYrMmRTM3o2anIzQTRNWSttSEFUNE03cEF0bHI4S2xMZTgv?=
 =?utf-8?B?dHBZa3REWVRoeEFhbVJVRWh4WXhsQW1zWjl2dmhuN1B5by9yNkJ4bEhBM1R5?=
 =?utf-8?B?UlBJd1ovZ3A0NjI3Z3cyTTFxQVZTcEVZcWlmaldzR1NCTCtJZTVqMHRtRjc1?=
 =?utf-8?B?QXJ6TXJ4WDVDK1ZYV0lYckhVQloyeTQxWFZWaWt1QmFUckF5QUZDRXpxZkRw?=
 =?utf-8?B?MHlDMDZLQUR5RzdLQzdYNG1lbkkrcXhwMzl1amN5UHBsanJaYi9VR3ZScURs?=
 =?utf-8?B?UkFGaGp4QWdrd0lheHF0emtCSUNkb3lJOUkrNkpVK0t0ZkNmZlozUCs5R3BO?=
 =?utf-8?B?ZTNLNEtJYVpWekVRdUN4ck1KSmgxTWZ1UmNGdFlSTmxrME93clBVT3pxQVdy?=
 =?utf-8?B?VTM1VXZpWUE4dkljY0h2NnVValZMUE1CMFJacGo5N2FHRDh1V3Z2bzRRVmIx?=
 =?utf-8?B?U1N0eUd5Q21PQlhma0YrMEJBdjlvcEM1czR6RFJ6WHdnOFdnNUNsQXFScmMv?=
 =?utf-8?Q?BoKfZGP5eTaNc?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f837e535-8575-45e3-1b9a-08df61e17ba1
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 17:15:18.2348 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0679
Subject: [Buildroot] [PATCH 05/10] package/gstreamer1/gst1-plugins-ugly:
 bump to version 1.28.10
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,TVD_SPACE_RATIO,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For more details, see the release notes:
https://gstreamer.freedesktop.org/releases/1.28/index.html#1.28.10

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
 package/gstreamer1/gst1-plugins-ugly/gst1-plugins-ugly.hash | 4 ++--
 package/gstreamer1/gst1-plugins-ugly/gst1-plugins-ugly.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/gstreamer1/gst1-plugins-ugly/gst1-plugins-ugly.hash b/package/gstreamer1/gst1-plugins-ugly/gst1-plugins-ugly.hash
index 53a8d7b0bd..e12605ba6a 100644
--- a/package/gstreamer1/gst1-plugins-ugly/gst1-plugins-ugly.hash
+++ b/package/gstreamer1/gst1-plugins-ugly/gst1-plugins-ugly.hash
@@ -1,3 +1,3 @@
-# From https://gstreamer.freedesktop.org/src/gst-plugins-ugly/gst-plugins-ugly-1.28.9.tar.xz.sha256sum
-sha256  550a52536962186f5488e06b5c08f31ae0f18400aee32a3385156d31cb4b1189  gst-plugins-ugly-1.28.9.tar.xz
+# From https://gstreamer.freedesktop.org/src/gst-plugins-ugly/gst-plugins-ugly-1.28.10.tar.xz.sha256sum
+sha256  4805392d6f87d745642ffab4ff65cfbb8fb2b99f973400e3ecea4efb3642f3b0  gst-plugins-ugly-1.28.10.tar.xz
 sha256  6095e9ffa777dd22839f7801aa845b31c9ed07f3d6bf8a26dc5d2dec8ccc0ef3  COPYING
diff --git a/package/gstreamer1/gst1-plugins-ugly/gst1-plugins-ugly.mk b/package/gstreamer1/gst1-plugins-ugly/gst1-plugins-ugly.mk
index c0aae4ea70..992784a906 100644
--- a/package/gstreamer1/gst1-plugins-ugly/gst1-plugins-ugly.mk
+++ b/package/gstreamer1/gst1-plugins-ugly/gst1-plugins-ugly.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-GST1_PLUGINS_UGLY_VERSION = 1.28.9
+GST1_PLUGINS_UGLY_VERSION = 1.28.10
 GST1_PLUGINS_UGLY_SOURCE = gst-plugins-ugly-$(GST1_PLUGINS_UGLY_VERSION).tar.xz
 GST1_PLUGINS_UGLY_SITE = https://gstreamer.freedesktop.org/src/gst-plugins-ugly
 GST1_PLUGINS_UGLY_LICENSE_FILES = COPYING

-- 
2.56.1
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
