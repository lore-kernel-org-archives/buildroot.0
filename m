Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9E2606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 16:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iXrN2g2M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sairon.cz header.i=@sairon.cz header.a=rsa-sha256 header.s=google header.b=dlzLJFZ3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 44CE080DEB;
	Mon, 30 Nov 2026 16:58:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7vHvsdEJr1HY; Mon, 30 Nov 2026 16:57:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 739E180DE1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796057879;
	b=WaadwqlG2RAvzKEGja8XD5ZNYtM+EHw5iY0VpLLbOSBlqXOgeRjXO6e1+1AWtKY/fr5y
	 KPxs+ojfDjW/f01YMPhlBU8nGnvQHFxE3Z3jwKmuixL/9S5zWyJrzpYS38o8gc9nwFC7q
	 bPQOwb2Znq+MWYb3omqtjhrcTHmcctqhmwm3JcgSkve9/OzhQOBAcJEFkVY0Phty0YBhj
	 wGFOABzAdUE2dr2HFoCuDmzFP7aZcEHYKH0SlU8TwVoKFsatGXJTxq4z7o5zaD+waudAN
	 fsFbKIfxNCvtEAbz7rPWZ4HJ0bz2NDMZZkcB/pFV8nm8X+fteeFHbUmruB4rFiCH6hA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796057879;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=6e1+HruFGr8YCiAH5JWgboeoJVYINZbRA+HBw437dQE=;
	b=TCNCIwk03+KSXw29ikgETUiZHwBFUx/BGrki0nYdQN063ut5BmIV+QmNpgZBFAh7NT8r
	 i5Wcx6KUrUgT0F4+fYDB0VdgfflfenSfZeRtEcF1hQVKHsKkr8N50I6pXNprNsljdQQmg
	 4CL+vDLKAlcmzm3dGjwmqM+cPD2K0/2z8mU2fItBvNm5abxHKwKuvsp0EdHA4zcD5wCPZ
	 hS/qLNKMHJu5oR+OcrlxZ3dUtXR7c8r02aW43L8ut/uszr25Z7lhCiE08470ZQ/HM1TSb
	 ibkJg+DMo571Q/TtauqSREUn3PaROQApT6IqegkOA87W1j39BKf0yuMXtSCEhKkyWEw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=sairon.cz;
	dkim=pass header.d=sairon.cz header.i=@sairon.cz header.a=rsa-sha256 header.s=google header.b=dlzLJFZ3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796057879;
	bh=6e1+HruFGr8YCiAH5JWgboeoJVYINZbRA+HBw437dQE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iXrN2g2MFwi2Q2cCKAakmzJKJsdJhco6ZghqrR8n4z48vJ8Bj/MUAYr3cNrYyJF1o
	 y80+tcwIcZzDedOqNjP/ARvcOTfq+FTkquBAwpDhAIQTDVzxhrA/VKUaWvOnZN++lP
	 Jr1LhCL9mnf87Gk8LNGjndtN7A4GYw8zWnhq4vHSXxUq/kwIRKd1ulkB3ORly9evYI
	 Vd0jEmjlYAMspcVXFv+wHRsl318fjXGI5Il8eC/4AwATOmMLWhMhDDKEKhjocpdlQc
	 StPSjGLrr1knvkdw/OkkvSWCV0uaZ/ZbHKA6b+E5Gcs+dPbV+yuKZCI8KIv6WNLNK8
	 Q/eg6CO56I6VQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 739E180DE1;
	Mon, 30 Nov 2026 16:57:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 002BA49D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:57:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F1BA680DE1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:57:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6cBjkm5_sFxg for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 16:57:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AFCF280DD8
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=sairon@sairon.cz; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=sairon.cz
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sairon.cz header.i=@sairon.cz header.a=rsa-sha256
 header.s=google header.b=dlzLJFZ3
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AFCF280DD8
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:57:56 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so87882875e9.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 08:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sairon.cz; s=google; t=1796057874; x=1796662674; darn=buildroot.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ljVM2qrKzHuSdBBQnVUN1pUH09aNxGnf0KlJOoCTkgI=;
 b=dlzLJFZ3wldGZsheYrsTmDliCMuvraUOQ/IIsOd93aPGrcHgCBVCY1tlzQn5AdOAIZ
 sQkShdjCbMGuE9avnUaOBsO0WaAPGoUtrJL2rborA9bD/jdN0TvrUw+LDs4Ga660NRF7
 H+VyY+v7yrUNLguPK8Aht3CSia2xWKPbCwzi34KW02yrfmJFE7JglDBdLs1/1KZ92xwQ
 E6O1MSRqYepBw8bOFQ4ungtKzqxZbUjaKfcJY5JaBAIJuQAtPbR1shMsgHhBsQaBNj2g
 rFxoWpe2Uz210ZtrZBRqTfvZ1v7Hc0fNadfnOqv7V4OxvMoNrSKc0Hmo5GI/KF3nIWvC
 0Wqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057874; x=1796662674;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ljVM2qrKzHuSdBBQnVUN1pUH09aNxGnf0KlJOoCTkgI=;
 b=LAdDv7tVL7AADzVUAKwBRUtc2LQ+23TRmYMg5p9xOJ6YoosJ4cLtXPwxSDGKcDzjyx
 dvA9pdAZcDJF0CNtvRO3laagZAWK0vSdUAGgaVY/k0qjuYfGjN1YSJXXEIlcTRkO21qU
 yqe+7OPdQ7KVYRYmAnuDAXEZmO3PjsIGpyX6cPpdBL5rfaVekKFMpB5bo+ZK6UOJE/ev
 1w7wCLrQNln1DV7O76vohFek/1l8fmy5K/t9pXAeoB+ih2W9H0j2/0hbpnzxKo4wV4nC
 hpXg6c1uYVO29gAl4OK3vvgHEY6zUljW4a3QX/2KNW6FUiNshR8JeQFZHetIfu7EmFkI
 OnvA==
X-Gm-Message-State: APuU4Z8UG8EOmpDXJoKAqIkawgzHovaYJ8LPYkVMLYS+o7vNzdXR1TGc
 zsCsjqHks3ewPbAAlCt/eP+A/5C+PPrJ/evLFsIybiRWpYPGdtsnRmvf2yWeFckODpmEw6/cfSi
 fHVCSZhQ=
X-Gm-Gg: AZFdTZfxmnC3PPpy+/wmCD9BzuCiyfqHnpNBqJRPXAuh7xfDmDZeyCDE/ShwhzT8CAz
 RqOf108CaiZ8AcWbdH+MMWVUgPzt5vQNfbXJUnVAJdF3S5XL+q4aaGxQo4I+ohnCpEV92d6dT06
 5qDNKFdAkLpyZ07EmEVDRU3e/KryNIq3+ZWaCRhO+GX3comJv9Qg26II8ITmwCTbmM/kPqLVoPc
 McWw3lriF4fq1dMqRNFAk6LeI7uDAm3H4RTgGQhLWaxH/5fyfdHVTzlZRysfanPWyP0Z6Dl7jWD
 ngyHRw3QRcYVw1K+fx2f3iQNQqxvRJN4YzSDj5zudbkq/vcfvGmTr7uPy32Y/o4UxYnhNSeDC0V
 e3Vbem0odbLycLGrC12iuppqHBDJZxhbyxaWKNLpcqMFGsOs67o2GiG9vKbfd0ZopYs1CpGb9Yw
 yD5u+vwA6TSCcmYZ5gTTaXPDzNTJt5wwCfq8BTXaC8gTW8Sj9g5pNUgt/FErpntw5DZ7yUtaYVm
 sN67+rogAtXTdeTjLXQWb6Kc1a0KXkwSMwnru7/4BSCnoPoYN/AeS8k5Pg+nw7g/h7t2Tdey2Pz
 oLlaq11004YD9xQvQvBQFTB0zBNZVDbVQBFttbgK5a+tMCO4iHU+MsxQHjKGElmSOUwAIafkCd1
 UGBySWFbasCiGzn3HUC7mYowfa+9XezwlG66/Xfg=
X-Received: by 2002:a05:600c:a08b:b0:4a5:87b3:ddc1 with SMTP id
 5b1f17b1804b1-4bb88922c52mr636061955e9.13.1796057874334; 
 Mon, 30 Nov 2026 08:57:54 -0800 (PST)
Received: from krabice.siamese-palermo.ts.net
 ([2a02:8308:5084:6400:9c5f:33da:d2c3:ec96])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b09bsm1714236645e9.4.2026.11.30.08.57.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 08:57:53 -0800 (PST)
From: =?UTF-8?q?Jan=20=C4=8Cerm=C3=A1k?= <sairon@sairon.cz>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>,
 =?UTF-8?q?Jan=20=C4=8Cerm=C3=A1k?= <sairon@sairon.cz>,
 Christian Stewart <christian@aperture.us>
Date: Mon, 30 Nov 2026 17:57:45 +0100
Message-ID: <20261130165746.1472865-2-sairon@sairon.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130165746.1472865-1-sairon@sairon.cz>
References: <20261130165746.1472865-1-sairon@sairon.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH/next 2/2] package/docker-engine: security bump
 to version 29.10.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aHR0cHM6Ly9naXRodWIuY29tL21vYnkvbW9ieS9yZWxlYXNlcy90YWcvZG9ja2VyLXYyOS4xMC4x
CgpGaXhlcyBDVkUtMjAyNi0xMzUxMjQgKEdIU0EtdmZtcS1yMzczLXg4OWYpIGFuZCBDVkUtMjAy
Ni0xMzU4NDQKKEdIU0EtZmZoNi04amNnLWNqbXcpLgoKU2lnbmVkLW9mZi1ieTogSmFuIMSMZXJt
w6FrIDxzYWlyb25Ac2Fpcm9uLmN6PgotLS0KIHBhY2thZ2UvZG9ja2VyLWVuZ2luZS9kb2NrZXIt
ZW5naW5lLmhhc2ggfCAyICstCiBwYWNrYWdlL2RvY2tlci1lbmdpbmUvZG9ja2VyLWVuZ2luZS5t
ayAgIHwgMiArLQogMiBmaWxlcyBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25z
KC0pCgpkaWZmIC0tZ2l0IGEvcGFja2FnZS9kb2NrZXItZW5naW5lL2RvY2tlci1lbmdpbmUuaGFz
aCBiL3BhY2thZ2UvZG9ja2VyLWVuZ2luZS9kb2NrZXItZW5naW5lLmhhc2gKaW5kZXggOWYzNjAw
YWY0YS4uNzI5MGM5ZDBlZiAxMDA2NDQKLS0tIGEvcGFja2FnZS9kb2NrZXItZW5naW5lL2RvY2tl
ci1lbmdpbmUuaGFzaAorKysgYi9wYWNrYWdlL2RvY2tlci1lbmdpbmUvZG9ja2VyLWVuZ2luZS5o
YXNoCkBAIC0xLDMgKzEsMyBAQAogIyBMb2NhbGx5IGNhbGN1bGF0ZWQKLXNoYTI1NiAgNTJlZTlk
NTA0YjBmZjI3OGZiNTkxOTU2ZDc2MWY2ZjVhOGYwMDA4YjZiYzZkMTliYzI5MTY4NTZiM2Y3MjVi
OSAgZG9ja2VyLWVuZ2luZS0yOS4xMC4wLWdvMi50YXIuZ3oKK3NoYTI1NiAgMWRiNjA0Nzg4MDcz
YWU1YmY5MTU2Nzc3Nzc0NmQzZjI2OWE5MWQ1NDYyMDljYzljMDA5YTI2MTEzMDNkM2ZhZSAgZG9j
a2VyLWVuZ2luZS0yOS4xMC4xLWdvMi50YXIuZ3oKIHNoYTI1NiAgN2M4Nzg3MzI5MWYyODk3MTNh
YzVkZjQ4YjFmMjAxMGViNjk2Mzc1MmJiZDZiNTMwNDE2YWI5OWZjMzc5MTRhOCAgTElDRU5TRQpk
aWZmIC0tZ2l0IGEvcGFja2FnZS9kb2NrZXItZW5naW5lL2RvY2tlci1lbmdpbmUubWsgYi9wYWNr
YWdlL2RvY2tlci1lbmdpbmUvZG9ja2VyLWVuZ2luZS5tawppbmRleCBhNzAzYzExODI1Li5mNDQ4
Y2Q4NWZkIDEwMDY0NAotLS0gYS9wYWNrYWdlL2RvY2tlci1lbmdpbmUvZG9ja2VyLWVuZ2luZS5t
aworKysgYi9wYWNrYWdlL2RvY2tlci1lbmdpbmUvZG9ja2VyLWVuZ2luZS5tawpAQCAtNCw3ICs0
LDcgQEAKICMKICMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjCiAKLURPQ0tFUl9FTkdJTkVfVkVSU0lP
TiA9IDI5LjEwLjAKK0RPQ0tFUl9FTkdJTkVfVkVSU0lPTiA9IDI5LjEwLjEKIERPQ0tFUl9FTkdJ
TkVfU0lURSA9ICQoY2FsbCBnaXRodWIsbW9ieSxtb2J5LGRvY2tlci12JChET0NLRVJfRU5HSU5F
X1ZFUlNJT04pKQogCiBET0NLRVJfRU5HSU5FX0xJQ0VOU0UgPSBBcGFjaGUtMi4wCi0tIAoyLjU2
LjEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxk
cm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5i
dWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
