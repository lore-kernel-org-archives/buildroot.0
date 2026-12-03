Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3E6606A322
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 13:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Nr4T8sAt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E45C1864F9;
	Thu,  3 Dec 2026 13:26:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QQsE7XxP4GlE; Thu,  3 Dec 2026 13:26:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 126A2864F2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796304360;
	b=aDgvLMpS/QlvwwMI53/LB/4VMXdC1xcVMoSUNbFx4KXLdlc+POmN9jKPn3Le7buA4y6R
	 9ZE9oSF8CkCcQPGVhrQ8XBPCEUQpTO5sLcCEvontzWOoexyb9efAumVhyYwaI9d77LLe5
	 lD8ncqfOajOfiY87MB5IsPhuWBZX1f+VdWVtcgxdp6PKvEXy/MQftLQqYdnDQKvqBSQRB
	 GeumwSdoJRV3DhH4KOkyNjgzTHs4XTDDwBM5EHdUNPVb0B0Z4PfbcMgjrBxW3RHEk2QEu
	 p9Y2hBiE0Vzv9uGhxJooRwUZQ4vPYuw0HSPZvgydnmLb/FO7WKCYiD1OniYjyGGIrpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796304360;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=btQUwian+K3De6dOwc6k9EjDbmTe4S0/44Tg8REvH5Y=;
	b=UeL5KU1T9myC820tF0NikmrscZayfeDmCcRhpfQFdbhTpgNu8jMwapwve7o4FdMcsIme
	 tjGxziZFzDl0MdbseElAdDB6JQUgeux2w5lCJNQanKdnJgoGCgC8iIh3ZCc30RRNuYiZX
	 EvR6IIFIu6KywLX5txC66vmB2g/mba2uSVLgTH28mAIZ51+UputwZbkagcIGJdF730I1z
	 wVOQytzacrBr1DFVKe4AwKFZKqMorO3IIEVaI962siwqwXZhBMCUUXxlPuZfUk3E5CmTM
	 OrtSwhD3nl1eKboNB8uVq8ogJamjrp8rIXaIp/nVus9ZigdjHFHCXHUuIQ/i90tpI6A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796304360;
	bh=btQUwian+K3De6dOwc6k9EjDbmTe4S0/44Tg8REvH5Y=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=Nr4T8sAtFNQFoleHCi+mf6+y2jvycp55tN2pFeeAgVYl+4W5eAI1fpFIQJ6cmLwch
	 TweniUj2y4BRLSgkaOZSUU3pq92rZbei+vsupdwgM1ngDirsc4f4yQAQFETfwtZFen
	 I+qjwkAH9Wrj2Jq3QhYyAa3LGinb8RLSM3DfeqO2hydM1YpwM19dC9Zz2bQAuTTBd+
	 YA2LFJFot7ENxhCeSAJG3N7NoQlwYjXPP1upU6Y9n3z9Eisv+ddEr1UEF8Fsv3fXA2
	 L74RONNyqk8Rg3vsA/4EASNHhJ5an21A3pw8+99PdHV/QEsnjMNW8FtM8OPuMkd+y6
	 iTQNPNjp3hO+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 126A2864F2;
	Thu,  3 Dec 2026 13:26:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 94E002FF
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 13:25:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 87248408FC
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 13:25:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gj0kJuIGVCJj for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 13:25:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5F51F408EB
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22a; helo=mail-lj1-x22a.google.com;
 envelope-from=jonhenrik@qbee.io; receiver=<UNKNOWN> 
Received: from mail-lj1-x22a.google.com (mail-lj1-x22a.google.com
 [IPv6:2a00:1450:4864:20::22a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5F51F408EB
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 13:25:56 +0000 (UTC)
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-3aff86b9d91so3218171fa.2
 for <buildroot@buildroot.org>; Thu, 03 Dec 2026 05:25:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796304354; x=1796909154;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vvo22LRIvbqfIK09lGAJ5UoY0P6MCKPxUT0mjmw1q6I=;
 b=xoXb6nnD0vFcKUKWGHeL5km2DMj0UZCGeKFvc6cqen91GVPXT5uYRbHdxFekPvTkZk
 A61rt3/c9GbL5cUnCWlmsxN840chaewJxOclXRrUNKoPUWgfmcahWGaqH3vz0F7vZLDb
 33roemwaJRf0r3WUUBPlHd6GsMV8Bp+1/YETunVyeg8ocV+B8kIb6x0shD3AqMmoA77w
 EIXaSGtuBZNlGRu5tgyQWew47IS1VXX/Ndxi2meFVAmRPUZ9qdNEm8hUCXKZ46dJ2+Qa
 kRlai+6RKbM0lWC5mQFlONPjTHd4YnsWuHmbJveKJL3kzecpJKg4DnMoH2tHHY6YqrZ9
 pQkw==
X-Gm-Message-State: APuU4Z/1K8TkdC1TcJ6Y9US/CWn4AbbPTcznoUX8z8WDJEAKcbXs90SQ
 HtR/hLJLytYF5g4CPNChsuPzWxjc2hwtQAT3RmXb4k1UGtXi3dhYBgRy9eDJFYk0a8PNr8uis5j
 4CVzNwWw=
X-Gm-Gg: AZFdTZcEJlyoZqR1Z0CaCSFxJ33Y7U2a9XcE09l2CmyPLOlANZdFQf+PziOIKHn7QO4
 xhI57PFzLep+1zXAFaf2hjcYdHGcXTQj8/AYWmF8yZvTEw18sJArCFxokPwMgORFPhbrrtXSQ8A
 c79YFiWnLiL9HZg//0OAc+7+TWH7aYm46Ec78KMmsHhrznMv2dg+ecwnlG1GHmNUu1CxPFK4G9k
 I8XzqOWt5sgHftScnOuykcS0zcNArfGg6gXNBpj2DsBUUrLdn+HXXw9BWZNXFrpNf6idsQbG/8b
 TFVG0ICIMVVo8a1M+O24oceknBATffe6Nve8Aub6bNzePuYtnptYg8XRSZYqJiXWyvzka2fEYTr
 JbkFVZJv5r1QJJOcTmhqUk/61v8BRxMoBcIxiiBP6PebIb8b9YJTU04LxLummfMeo8bXYrBpJoZ
 475ZjojRsp5RcUoywZk7pYaig+P5WcOacWCUXdReYROwawJs6zI+9lfRxUqrk6tGEny8Uqxvvh/
 EhrUvKvvpeINHkhS1HnDOSClslPKNG+lJgzCTM7NdsxaV3gaRIbE2asmEC6mZB89cUj39Q4P+Zp
 9wPnPP3bvM2KKme9mr0JK5DaK3AnxwX2GqS/x6OR6dVFCcoeMg==
X-Received: by 2002:a05:6512:6888:20b0:5c3:7e6a:2e8c with SMTP id
 2adb3069b0e04-5c37e6a311amr280006e87.63.1796304354166; 
 Thu, 03 Dec 2026 05:25:54 -0800 (PST)
Received: from nola.home (c6EC700C3.dhcp.as2116.net. [195.0.199.110])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c32313f9a0sm6696536e87.58.2026.12.03.05.25.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 05:25:53 -0800 (PST)
To: buildroot@buildroot.org
Cc: =?UTF-8?q?Jon=20Henrik=20Bj=C3=B8rnstad?= <jonhenrik@qbee.io>
Date: Thu,  3 Dec 2026 14:25:48 +0100
Message-ID: <20261203132548.1091862-1-jonhenrik@qbee.io>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/qbee-agent: bump version to 2026.49
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Jon_Henrik_Bj=C3=B8rnstad_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Jon=20Henrik=20Bj=C3=B8rnstad?= <jonhenrik@qbee.io>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U2lnbmVkLW9mZi1ieTogSm9uIEhlbnJpayBCasO4cm5zdGFkIDxqb25oZW5yaWtAcWJlZS5pbz4K
LS0tCiBwYWNrYWdlL3FiZWUtYWdlbnQvcWJlZS1hZ2VudC5oYXNoIHwgMiArLQogcGFja2FnZS9x
YmVlLWFnZW50L3FiZWUtYWdlbnQubWsgICB8IDQgKystLQogMiBmaWxlcyBjaGFuZ2VkLCAzIGlu
c2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvcGFja2FnZS9xYmVlLWFn
ZW50L3FiZWUtYWdlbnQuaGFzaCBiL3BhY2thZ2UvcWJlZS1hZ2VudC9xYmVlLWFnZW50Lmhhc2gK
aW5kZXggMzgwMzgwZTMzZS4uODEwMGE0MmIyMiAxMDA2NDQKLS0tIGEvcGFja2FnZS9xYmVlLWFn
ZW50L3FiZWUtYWdlbnQuaGFzaAorKysgYi9wYWNrYWdlL3FiZWUtYWdlbnQvcWJlZS1hZ2VudC5o
YXNoCkBAIC0xLDMgKzEsMyBAQAogIyBMb2NhbGx5IGNhbGN1bGF0ZWQKLXNoYTI1NiAgNDBmMzM0
YTMzZTgyYmI5ZDIwZTQ2NDNiZjQyYTc1ZGI5ZTdlNzNlYjUwNGQ3MTYzMDczY2VkYTQ4MWJhNDQ2
NCAgcWJlZS1hZ2VudC0yMDI2LjQxLWdvMi50YXIuZ3oKK3NoYTI1NiAgOWY5OWE0ODA5NTBhYTEy
NWUzMGJkMWRlNzlkZTQzYzA4YjhlY2Q1ZDMyNDM2NDA0M2ZkMGY0OWIwNzVkOWNkMCAgcWJlZS1h
Z2VudC0yMDI2LjQ5LWdvMi50YXIuZ3oKIHNoYTI1NiAgMDJkMDdkOTZiZTk5ZWIwNDJiMDFiYTY1
MDA3OWE0NDBjZTI2YTc4YzVlMGUxZTgwNjBjMzNhOGM5ZTIwMDQwNCAgTElDRU5TRQpkaWZmIC0t
Z2l0IGEvcGFja2FnZS9xYmVlLWFnZW50L3FiZWUtYWdlbnQubWsgYi9wYWNrYWdlL3FiZWUtYWdl
bnQvcWJlZS1hZ2VudC5tawppbmRleCA4YjRjM2RkMzA4Li4yYWQ3YTlkYWY3IDEwMDY0NAotLS0g
YS9wYWNrYWdlL3FiZWUtYWdlbnQvcWJlZS1hZ2VudC5taworKysgYi9wYWNrYWdlL3FiZWUtYWdl
bnQvcWJlZS1hZ2VudC5tawpAQCAtNSwxMiArNSwxMiBAQAogIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMKIAogIyBrZWVwIFFCRUVfQUdFTlRfQ09NTUlUX0lEIGluIHN5bmMgd2hlbiB1cGRhdGluZwot
UUJFRV9BR0VOVF9WRVJTSU9OID0gMjAyNi40MQorUUJFRV9BR0VOVF9WRVJTSU9OID0gMjAyNi40
OQogUUJFRV9BR0VOVF9TSVRFID0gJChjYWxsIGdpdGh1YixxYmVlLWlvLHFiZWUtYWdlbnQsJChR
QkVFX0FHRU5UX1ZFUlNJT04pKQogUUJFRV9BR0VOVF9MSUNFTlNFID0gQXBhY2hlLTIuMAogUUJF
RV9BR0VOVF9MSUNFTlNFX0ZJTEVTID0gTElDRU5TRQogCi1RQkVFX0FHRU5UX0NPTU1JVF9JRCA9
IGJiODUyZDhmZDU3YmEwODcxMTY4ZGJmNmYxMTE2MjFiZjdmMDRjMWQKK1FCRUVfQUdFTlRfQ09N
TUlUX0lEID0gZTRlOGQwNjI0NzNmN2I3YWQ5YjEyYzc2NzllMjJlMTRiNTJkYTEzNQogCiBRQkVF
X0FHRU5UX0dPTU9EID0gZ28ucWJlZS5pby9hZ2VudAogCi0tIAoyLjQzLjAKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxp
c3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21h
aWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
