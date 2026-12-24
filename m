Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AD7606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 17:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ljzWFbpq;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=F3TcbvXx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 786C080DFF;
	Thu, 24 Dec 2026 17:15:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6zMsVqS-Q2vf; Thu, 24 Dec 2026 17:15:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8DC2D80E49
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798132524;
	b=TDoMtLIX0YYIU5EIh6RrOZzGWmOEmlwBcxUefJNMtWeaqRK8pVEYj06uWAHTnvaFelPW
	 uBStlsQkP+S2TJjO45kM7slDgVYNZXu2jNM0RSlw2GMBqV3ppT+w6qEzJ4/7hacrYNk9/
	 0QljfUuRuANSFccYRmS0u+FZm+Ldvd84u7tS4r83LFULpEw/CuhUg7ls8tLeNjDoYGsiZ
	 BMfz3nb9emNbeDS0a49ZLTrXXu87eVfJ4EKZzbNa68oKHdKhFL39k2pGkyBmiRq6jsSHv
	 sz1d5TlSyO9miua6bhS0r8034D3Gp1RbezE7nWsv301xhlt5zu73txoAiNaCYVOa71A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798132524;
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
	bh=jCP3UWnk1i0nEh3Koe36Bu+8GIy+TGM9Dkz1kKGiPYY=;
	b=PTNSZbILnQpYeezJQpGjgtd0pk7VvM+WprFPVz8BrJtJMgjOxzeqECOSg3AUbVYCqHDW
	 6glSlIGgusgle/octdNgWXykhqK9x6ZNXHY4GLMrk6Es917pWjxLZJAsFbLpL9WdNcY7D
	 mCx0+w4qCh2y1PDUp3NS2amK5b2rAEEOIaPq7zt6k6rJRM5P88GcPKXECkzWuGRaI7iaA
	 NwR42EaIf/dTY/hadOO3qM/O5+D/iUKkdpCSAnYR0p9T4u/9idCLYsJZi67YZNX1BnRND
	 pyS3yAfRnDzXqHBs7HaNeoQcMP4q2oWnN+2e65nLIBeyq70hoCpjYnmK9dedyv6p0jA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=F3TcbvXx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798132524;
	bh=jCP3UWnk1i0nEh3Koe36Bu+8GIy+TGM9Dkz1kKGiPYY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ljzWFbpqna7lgAqehUQmEXsgcxvIJDmqQFtpuG+gAQh7Zem22CqgZZpI7CB8+b5it
	 WxW5qLv9NLfP6bIDXHkMkNmV/J5YTClJ3KCvqi+Y46/Y1smcYGCapwDbLGTnjAvMP8
	 1h2S6soeogPX3yBM3ovzOibFjj3Kaahy/IjCY8uIzQCI+FNZiERkgpMLUlSFoDK69C
	 zQOox8vvtFspKcr2wNkucrjXGQqeOK9V0ZWgIIxFdZfMD/UgGUY5O5yLQeywi+vXYP
	 b/rfDCg8f95sWHBxFhBtlNwZzGIcF7q3yqvIR2MPNp8xvaa8qtkUQJnh4KCk2F4uUq
	 f5Ukhqgw5HCTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8DC2D80E49;
	Thu, 24 Dec 2026 17:15:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B412389
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7CFF380DE9
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vEjnyBJxAmlf for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 17:15:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 86A5E80DDD
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d40e::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d40e::;
 helo=meupr01cu001.outbound.protection.outlook.com;
 envelope-from=tfx2001@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=F3TcbvXx
Received: from MEUPR01CU001.outbound.protection.outlook.com
 (mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40e::])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 86A5E80DDD
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HzmFaLywnQGuGn979EKi2zRMxGiOcwMJ9i2qP6Kh7VI=;
 b=F3TcbvXxTUYTJqsBnDzolI7gHhCNmQVyTdjmyEeT900u40kmdiwJgp4iwPQ3gq7XvWOIIR66v3N41R3avCQQMegB6LFcgqIRk/b37E9L0fzwYgygKRsYOLvYZNfUvmf/C9XtW0dQd/arFXyVhIu7M6hTDEk5TYbvtvHQmH13xZ0WXtRoc7IjWuvEfPqmtxDNqfmTZx6u9BXHL+1M7VPUUxqlUEetvY169k+7iknl2M+FT2bcNrMVivd4J3zFCHjA3cnta3pWbRcGPuUa1ghL7NiM3OJtP+Ivtozb6rl9ZxUKUy3q6C6Ohv7E/MYtahE3D7fZ643vzac57Wxr6qzl6w==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0679.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:292::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.13; Thu, 24 Dec 2026 17:15:13 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 17:15:13 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: buildroot@buildroot.org
Cc: Fengwei Tan <tfx2001@outlook.com>
Date: Fri, 25 Dec 2026 01:11:59 +0800
Message-ID: <SY8P300MB0041988ACC15C1CC6CB84E7DB526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
References: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-ClientProxiedBy: TP0P295CA0008.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::20) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261225-gstreamer-1-28-10-v1-2-cce02d1837f7@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0679:EE_
X-MS-Office365-Filtering-Correlation-Id: 51305144-66a0-4bab-cf00-08df61e17909
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|19110799012|8060799015|8022599003|25010399006|260925184616899003|21061999006|41001999006|23021999003|5072599009|22091999003|24121999003|24021099003|15080799012|261223233016899003|6090799003|1602099012|3071699003|26121999007|440099028|3412199025|4302099013|26104999009|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?dXFURHlTd3BUMkFURFREa3Q4OUpBRmwvdWZjcTRDRUNIK2tRa2QydGxwN2dU?=
 =?utf-8?B?cmdzd1hyMXR0ZEttZ1F4YlNTeDYvMHlucG9iUmRNWGZab2h4UW8zRHRtMXln?=
 =?utf-8?B?RCtwdG0vVGxVQ3RXWWJwMTRtU2VnVHIzRUk0elJLR3VCQWRPeXVVdEgwcXdN?=
 =?utf-8?B?RUJKR2dqZ0dFUW5YWFZZMytQSEprdUJ2Z3M1N1AwSW1qWUtCOGxrYlNOeFc3?=
 =?utf-8?B?T3UrYXA4RW9tQzNSZ2RyQkJYQXo3M0tlNnN6cDltOTdYVFMyV1lRVzI4KzhH?=
 =?utf-8?B?NythaWhaWFpTZmJTRTZxcjR5MWE4eFFxTkhIZzNLdHIrUkhJU0VFdGR0cmg1?=
 =?utf-8?B?VXVTMytNOHBTUlA3M2lZRDNBYUR4VkZIeWM0a3VTdFRqRkVrd3NPeHF3R3pa?=
 =?utf-8?B?VVFQOTRDZk5uaGpNTkRxOUQxQ2RyNGNjbjZmS1FVWUlMZDcyT0tNTjhudFVn?=
 =?utf-8?B?b3kxYUF0YUNLQVIvQWJDRWxYTkJzd29OenRGNzVWR25IT3V1bHplMHNyczZK?=
 =?utf-8?B?UmszVy9JbjRZL1g3d0lTb1JoTlMrbUNhZUJmWFJNcFNVbTZRT09tMDJuMWhs?=
 =?utf-8?B?RkxKMkhPOGJxbndLaXM0L3BMT0NhbS9SakZ2alRZc3FReVdhSEZQR2dnYXJX?=
 =?utf-8?B?NGUyT00zYmQ0WThDOVBubWlRbGVHTy8rSkRMUitsYkpWTGkyWTJHYXk3czBI?=
 =?utf-8?B?ZmJBdTRsaFZXcmtBcmZNb3hZU092bkZ1aFNWRHNYUnpBSlJ0SE1TNlZzZ0kx?=
 =?utf-8?B?UE8yU2VoUXJUSDhCYkZpRkhpbUpsaXlVUmZkenBQVGFPUHpucjM0dUpxZ1hK?=
 =?utf-8?B?ck5xa1ZGdExTSGZJTG5PUzEvTUp5VWVkMnJNYU9hR21haG5DQVZpS3FwUUk1?=
 =?utf-8?B?L3Ftb285Mjc4S1Ywa2tzbG5QOGRmWU9OSU9VY2E4a0xjVURtS2Fka0o4Q1BB?=
 =?utf-8?B?dHlReEE5VkxVQmVVRHJMZ29PeHltRmFoaUgvVFh4TExBUXRNcXVYOG9RMG4y?=
 =?utf-8?B?aTdLaTZwaXp3a3JuMjVtaE9zbDIzWThDRUE4ZFVnVkJtNFpXaXU0RFVQV2pF?=
 =?utf-8?B?OGs4L3Bjak9YYjhFRkluNERmdzhDSlJYWEVkUkI0N1UxWVNHNW5KdG9keVNx?=
 =?utf-8?B?YVlSYlg3ZFNwUVpkL0lCQTZqM20wTkhLWVR3Q0ZQbmkweDNpUVRlUUtDcmZh?=
 =?utf-8?B?SGdjem9XeGU0RTk2bmxtbWU5SmgxeFZsVUVIL0Vmd3NWRTM3YkNCdmFiRFZR?=
 =?utf-8?B?bEVDMTh4V1BHd21GM3RZb2ZjbFFnZ2xNcG9uQUlPR0FCNHRKWlh4SUFHNnBJ?=
 =?utf-8?B?VFNGZXpKRS9vOEMxektxV1FaYXE3enQ4cUUzeks1TTNzNHh2c3NUMDZtd095?=
 =?utf-8?B?SXRNQTNjbkU2UzJxZUJiZk9nSkQwTFZXaWlOKzcxa2Zza2VobU1UczVTQi94?=
 =?utf-8?B?OHVVcm5ZUUFsTEI3ZysxN3FBR2dNYW1ib1VsMDJlSW5pNkFSZU55NXY5Y29J?=
 =?utf-8?B?VkpsNHg0QTRqeFBDT1RCK2ZwMEk0QWQ5eXR1Vjh0bis4eThVM1lvUUNPK2dD?=
 =?utf-8?Q?a51P7FT1LGPJEwwSZAT/14cGPOP5Vu4xzdluwtpVWIue6X?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UldlcXVtZEdJdlJzbUVQVTJBMkl4ZE15a0NkMlBRMHdBUk00S09DR2xSNWNp?=
 =?utf-8?B?ZUhMZzN5dXpObHdCcjBBdjBFZzNRU3JJWkVINStyUkJlSTJaS2l0WU9GbEpi?=
 =?utf-8?B?cnZGcW1QczFLYzl6aVMxWXBYMU1ZbjVxeCtQNUtFMUMyOFFpZWRBbldyNlRo?=
 =?utf-8?B?Q0tTc1FDYThGYWJRTmFWcy84Mld0Sng5OTQ5NDNRSW9rSUZZVWtjT05aMmVX?=
 =?utf-8?B?Ulo3V01saHRhYkR1T2NTWkMybytaVXRJclBvajM5elRPQmhja3Q1bnhvN25z?=
 =?utf-8?B?S1RTOHdiZlQ3dnc3b2M0TkxhVk15TG8wbDhyNUhLeGk1L3pabXkvSzRWam1m?=
 =?utf-8?B?aTNHUk1IUEFORXU4NGFJK0MvZUVuQ0w5UzgweFVxLzRWbVVTVWhkMGJBSlEw?=
 =?utf-8?B?NTNQMzlURHcwN1F2ak9hSVpsL3RwUENmeHhwdHFOdWNqOUhqWCthZUREWk5R?=
 =?utf-8?B?YVdINEtZK0s5YlZaUld3ei9hUGVyWFJsTU5aR3E3eU5XWkFpV1JxSTI3d0ZI?=
 =?utf-8?B?RU5FQ1BONzQ5UEt3MTVLakRSY0U2MUVoa3pZYkt0ZzZDcG9BT0p4bTI2ajBF?=
 =?utf-8?B?SktqNkZ2NjlmMWdQcDByUTdYTHd4M1lvYitjd0dtS0hpNUNhaUtzVWQ4RXpY?=
 =?utf-8?B?MTB0K29DN1l2RHpLaHliMnVGQWE1OHJWNUhPOHVIVWNJeWs4SDlWRGg5VGtq?=
 =?utf-8?B?bmVuS3FsZy82bW5adUhJWXVGVXhqUzI1NWJpUHJQV0dVNXloWDgzWEUzMWVE?=
 =?utf-8?B?L1V0clJQMnI2QnNUNUhYMjc4dStyNXhoMGZKbCt0U3NpaXVSOXdSKzNadm4w?=
 =?utf-8?B?Y1A5djBDNlUzZTNBb3BNcVpRUXlGVzg5SjEvb1hrZTV5TGplelgraXdZOVpH?=
 =?utf-8?B?dUVLeDhSK1hIUXJYTDFZaCtTaVcwemd3QnVtSEdxTE1hUzF1Z2VpSWxDQS92?=
 =?utf-8?B?YlNHLytGcERSdEdoc1dBdXhXMWtMOVI4ZG1BNERyakx4bjUyNWFxdWZ0WS9z?=
 =?utf-8?B?R203bkt2YXBoc1ZFN2wvMys4eDI0WE1sVEJYTUI3VXJmUXBodTdaVk9TaFUx?=
 =?utf-8?B?dkF0a3pjS29PYzArNXJXUkxKbllCRVcya2JoNzJJM0JFSDArUWdUTi9aQUlL?=
 =?utf-8?B?T0JjKzJESnZnUVBZWXVpSjRnTFpyT1p6aGl0M0l5Sy9uT1JkcUZTQ0V6c1E5?=
 =?utf-8?B?VG8rSk9KVnBTS0srU2RkdDZZZTJsWStjdktwaFdqSTB6aW9CWUpFUDRpYWRw?=
 =?utf-8?B?U2I4SS9PdnM4ZnFxUXBxQjAreHNOanByNzF4ZThxS2JKKzc2RktZVVZmV0xt?=
 =?utf-8?B?WitvaHljRkgva0JPL1hUOWNzVVdaQ1pMa0labFZKN0xoaGRqM0lBMFdxTWQ0?=
 =?utf-8?B?eG5JMjQrd3FGL0E5S3MxNmpVRWRtNmdvNlE0TzdaWWlrSHVZYkgrUVNjeU92?=
 =?utf-8?B?MjJGNzZwUDhXK3RZZi8ya1RUV2l4RWR4Zm5kWnN3VlNIWUIrZGRoTCtlL0Ry?=
 =?utf-8?B?aFNJSXFjd2p3OHhPNUQwUk1mYXBBU1FRS1Z3MEFUcldsUW5OUktGd3RrUHhI?=
 =?utf-8?B?M0o0TmU2RGljOGpDdi80WnhFcmFaRUNFcHNZMEk5VThkZDhncytndDA0WVRM?=
 =?utf-8?B?NnRUSEhGLy84WDFFQVFhQ3Nyc1JIZitHK05OMUpaSkRTZkxDR3ZUWGJ3TytH?=
 =?utf-8?B?V3lURFFmV1MyUy9wUlZRRVVUazZkRjdXQzh5dE1ybmYwQzB6bkJRRzFQeTFl?=
 =?utf-8?B?U3pNbDN0elhSUVo0R0xyTU9MTE4vWmxaZElwTjd1dVRJbmE4UWJFdlZPblFO?=
 =?utf-8?B?K0RCOWcvdDFtTmduRHRkcDZXZFcvTmtDdVRLYUpxRUptWmllTGpKRnBhNE5U?=
 =?utf-8?Q?X5rjtlY/AFOUP?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51305144-66a0-4bab-cf00-08df61e17909
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 17:15:13.7676 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0679
Subject: [Buildroot] [PATCH 02/10] package/gstreamer1/gst1-plugins-base:
 security bump to version 1.28.10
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

Fixes the following vulnerabilities:

- CVE-2026-145198 / GStreamer-SA-2026-0108
- CVE-2026-145195 / GStreamer-SA-2026-0111

For more details, see:
https://gstreamer.freedesktop.org/releases/1.28/index.html#1.28.10
https://gstreamer.freedesktop.org/security/

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
 package/gstreamer1/gst1-plugins-base/gst1-plugins-base.hash | 4 ++--
 package/gstreamer1/gst1-plugins-base/gst1-plugins-base.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/gstreamer1/gst1-plugins-base/gst1-plugins-base.hash b/package/gstreamer1/gst1-plugins-base/gst1-plugins-base.hash
index 6689eec005..1ba1f3333a 100644
--- a/package/gstreamer1/gst1-plugins-base/gst1-plugins-base.hash
+++ b/package/gstreamer1/gst1-plugins-base/gst1-plugins-base.hash
@@ -1,3 +1,3 @@
-# From https://gstreamer.freedesktop.org/src/gst-plugins-base/gst-plugins-base-1.28.9.tar.xz.sha256sum
-sha256  c1fda668b520e6aef763c0eb962c032c9fe52bce322e8b00c69b4e9e847bddc1  gst-plugins-base-1.28.9.tar.xz
+# From https://gstreamer.freedesktop.org/src/gst-plugins-base/gst-plugins-base-1.28.10.tar.xz.sha256sum
+sha256  b8794b37bf24ab961444a32e4584d80718ef46f6172b5894a1cff472703520ab  gst-plugins-base-1.28.10.tar.xz
 sha256  ad2eec519ebd4b5df86ea84dff24ae3bfa2edea846a703b58902dd221ae375db  COPYING
diff --git a/package/gstreamer1/gst1-plugins-base/gst1-plugins-base.mk b/package/gstreamer1/gst1-plugins-base/gst1-plugins-base.mk
index 1c304ff25d..9b50aa40ad 100644
--- a/package/gstreamer1/gst1-plugins-base/gst1-plugins-base.mk
+++ b/package/gstreamer1/gst1-plugins-base/gst1-plugins-base.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-GST1_PLUGINS_BASE_VERSION = 1.28.9
+GST1_PLUGINS_BASE_VERSION = 1.28.10
 GST1_PLUGINS_BASE_SOURCE = gst-plugins-base-$(GST1_PLUGINS_BASE_VERSION).tar.xz
 GST1_PLUGINS_BASE_SITE = https://gstreamer.freedesktop.org/src/gst-plugins-base
 GST1_PLUGINS_BASE_INSTALL_STAGING = YES

-- 
2.56.1
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
