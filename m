Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46838606A32A
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 16:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Kj4UTUoA;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sairon.cz header.i=@sairon.cz header.a=rsa-sha256 header.s=google header.b=gZhL4L7x
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0B66060721;
	Mon, 30 Nov 2026 16:57:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QspN1lZQbHxu; Mon, 30 Nov 2026 16:57:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1654A60766
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796057877;
	b=FUpsk/vsgEhPKDTMJCCInteZgVg9LLy87y+ZNZVNaBxdUAHcYok6iOy9IvpCArbRY47s
	 QgaKR1+RBTNf/xqjNgZqH7N9+eLKFHAfM4z+p0NbjC1MIPCX53Xe2hbQEHux6WFb9GMmU
	 0hCHIy0pGGvEPMHL+caDrPndSktGsnHWfuyxGYfzM14JmIW4++I9WxemRHtuATvb8H44E
	 qm6zSJJ+VUXjK04V+W7MOsc++d6TaosGXWggG7dWT5CO9ZxUsxsFYOTenMRcfFB6KAhqy
	 jdc2UoZHhrr0kxheZoHPsCi1LlVBnuZjIIUP5QqeLJgJVt0LN8yNEtWkrDtjx4bxFGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796057877;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=r0Xyg5qeaQrQWhvo+AlVDB6DIrXHor6wLJaJt0xh2IE=;
	b=nm1uuadFk2ru8XqMemFh60dU8bEhcP77AuQcr2BxOIC/TSwwSpvfg2Fi5Ai5nQGqy7q/
	 3tZMv6+y8hChv5EbCvbUCYbaf9AC3WcJHFKRMJjG5Lr6gc3VrO7zCgrYqIssX6/sYA7sA
	 GkzJkPFafkjl87y3w4ZxrwKAIARNu1kcotur8i5rZMX7ZLD4PEJyAUZeuRXzzVxX5yscY
	 GQymD/374DqrSS9/kH528TYJ1h+Cg4ppY7SYMz3JTnKkv1B47QOM2wlwxHeIloFzsYsmG
	 8oBoW1KXrHpWxOAC+aYUlcDAwr6pQdViwAi/Ip8vERtkBs2iISCHiGPSEJuu6ZmOghQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796057877;
	bh=r0Xyg5qeaQrQWhvo+AlVDB6DIrXHor6wLJaJt0xh2IE=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Kj4UTUoAeOL7wmDw6kx3vxlpSddgBY8QkOBMZvntO+V6NPcLpcaQy+miLRvWEP1Ig
	 9F+yVb11spBXsovuUGi7VvRei6aNLZFyDqD769cJpoe8OCEaC04grbyf3GzWf5l5LT
	 HO0chiWX6rUu5PaHLHv1Hr4mNa3nsnL6TpRLPj14CG5A069YAD0NgX55nC4D5W/LTr
	 p88sM70GI7aw+FhjXDCYmuffRP4Yp9RkmkyA1iVVMCQiQe4Sm5s8NkMfcxWXrTcidB
	 WMdYYmgaa9h/6BYTIcLhjzfWSrPAElT8dvye+tZB5fMJSlmYLmKC+8XoeCQncM2pFF
	 G8crZBzFnpSmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1654A60766;
	Mon, 30 Nov 2026 16:57:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2965149D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:57:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1AC8040662
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:57:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Df3ThM1NBU3M for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 16:57:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D86FD405FB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=sairon@sairon.cz; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=sairon.cz
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sairon.cz header.i=@sairon.cz header.a=rsa-sha256
 header.s=google header.b=gZhL4L7x
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D86FD405FB
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:57:54 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb606491faso56115365e9.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 08:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sairon.cz; s=google; t=1796057872; x=1796662672; darn=buildroot.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5uejDVoQbEv6pKE3b1yii1gif2I94JkIMzuiNT0b10o=;
 b=gZhL4L7xB765sGRk0726idqev+FhXFACbLXCl5BxOPkWcdADKWNYCw1EEYiU3Atscn
 UxD4EQHbmjvhwGOH1zusybcn8Fx/Ot7V4PgfOsTqWFv7qDEzDfZx520C8tg/IlekufIO
 wD2JXUI7upQyEHBHvWCT+3Dylrf7okrzJhEJQnHh5Grt86fkdvISb0Z3rf/e9z+qYRQ7
 md2IjpBH0z1kaNQ2LgLQWA3e99cBZ8jwkyljFDZsSOefIS5ldKJsagMBc+NYFfjwEEKu
 yKm7woWKyL76UpkpUmBnDtshLtgVpznlgEAbVmO1n8duK3jKJY064zwtdkRmdI08Ld3J
 Jsyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057872; x=1796662672;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5uejDVoQbEv6pKE3b1yii1gif2I94JkIMzuiNT0b10o=;
 b=hQJuH56Dr+IAd7kPd8pa3rlqXt4HJYXAhDNAf2Fx4JUKLrOZ9o2H2Ofzsi2oMhZiBl
 wm3SzqYbJwlgeomkEfrYRV87WCdZ4eIgbKywp8acSt22TvSnsZ+4sH8xwipHR3Y1gKnz
 eyk5IA/OIgd6+nMdLpXQNEUp9HruGJjImnbDJ8xAEoi0L7X8U2Y1zRLA8zg0dqbUzWfP
 Btnnr7e8fyOb2NlikTqiElQOH139duWyGxbBIJWs7lz4l3N7oJetLo3/g6QH1mlnUCVp
 Qkiw5tjBbX+N6sv8fXfpqDN69QStch2HNzsJGJh006AfChj58llb5dLQaoGfUvS0AFvj
 3kWA==
X-Gm-Message-State: APuU4Z/kqAAv7czop4AvX49w5IcKSOXOGMwqhHR6EjF/1oN1BDTWUhuo
 lCKKLQgb1DYgACi5DsfgvFQwezrbTkDRHxA5vTP0jHaWazPrXv0zGGMb/Li/CFexB+qYwnbpgUc
 xboINwVg=
X-Gm-Gg: AZFdTZdv5UV1GPN9sp7/q/B4cOiyEC77eXKSXIJiamQlBS8nKqk0eVNcsz9l876ygo3
 tAar2m4+Z89+Wpk9v1xW2LJmCwdL6jI72XsNAN1NC9lNTbkB3c+0gtmHoQn7NVL8UQ/ZozHDU/E
 XdpYN5o3tNjaysZg3SGhw9X0BRFk9mOIRP0V4tS4jyLcHpfV2eta86lWfcFnRIJWcc3AxJQLYoK
 m3iaVuNsdIPpL7JVBYPQrxs4MWGEy8DOxSQr9Dz0CVZ7MHd/COIuODqxUBUN3BRLHhvAQ2dCQuA
 ZIyS2iOzMX757yB5TTER8ov7q1+euX322/zIKfW41C4adRituFYvj26lQzDWz4a1cwdnhia50UP
 o9mTrOPzBhZVespc2yHTFG0jspzpgMhrImLCK5dYskkBK5WzVQtbMDGixfbcOcH+7uw1z2AWljf
 glQAPPGiR+WAYCXYuyftY2P3+yfwZdUDv0XTu9rnnS1yg4gKN+ZCXxzF4Yxf+bDJB6ZjRigIeY/
 TsaOFI6bbASvOHxve6hBqCVkjw71rgnO9Enzhn2vZacCrj9oAVJwDXy2Y2OU0UVnfAqAnfeQiC8
 NFJXz42aw6UN2FTBTYIVbI3kj4dkQ2uZXBrwgYqQaMIGjqBeUgUGKCDD8rJk00jwWGU4qdc+uY2
 jRZGdJSUgXjqUv3zp0pXYz+nSN3tiGwfMi1CDtTc=
X-Received: by 2002:a05:600c:a0b:b0:4b7:6a8b:9df2 with SMTP id
 5b1f17b1804b1-4bb8882432bmr677148815e9.25.1796057872286; 
 Mon, 30 Nov 2026 08:57:52 -0800 (PST)
Received: from krabice.siamese-palermo.ts.net
 ([2a02:8308:5084:6400:9c5f:33da:d2c3:ec96])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b09bsm1714236645e9.4.2026.11.30.08.57.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 08:57:51 -0800 (PST)
From: =?UTF-8?q?Jan=20=C4=8Cerm=C3=A1k?= <sairon@sairon.cz>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>,
 =?UTF-8?q?Jan=20=C4=8Cerm=C3=A1k?= <sairon@sairon.cz>,
 Christian Stewart <christian@aperture.us>
Date: Mon, 30 Nov 2026 17:57:44 +0100
Message-ID: <20261130165746.1472865-1-sairon@sairon.cz>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH/next 1/2] package/docker-cli: security bump to
 version 29.10.1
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

aHR0cHM6Ly9kb2NzLmRvY2tlci5jb20vZW5naW5lL3JlbGVhc2Utbm90ZXMvMjkvIzI5MTAxCgpG
aXhlcyBDVkUtMjAyNi0xMzU4NDQgKEdIU0EtZmZoNi04amNnLWNqbXcpIGluIHRoZSB2ZW5kb3Jl
ZApnaXRodWIuY29tL21vYnkvc3lzL3VzZXIgbW9kdWxlLgoKU2lnbmVkLW9mZi1ieTogSmFuIMSM
ZXJtw6FrIDxzYWlyb25Ac2Fpcm9uLmN6PgotLS0KIHBhY2thZ2UvZG9ja2VyLWNsaS9kb2NrZXIt
Y2xpLmhhc2ggfCAyICstCiBwYWNrYWdlL2RvY2tlci1jbGkvZG9ja2VyLWNsaS5tayAgIHwgMiAr
LQogMiBmaWxlcyBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZm
IC0tZ2l0IGEvcGFja2FnZS9kb2NrZXItY2xpL2RvY2tlci1jbGkuaGFzaCBiL3BhY2thZ2UvZG9j
a2VyLWNsaS9kb2NrZXItY2xpLmhhc2gKaW5kZXggOTE2ZDlkNzZjZS4uYTUyNjY4MTEzNCAxMDA2
NDQKLS0tIGEvcGFja2FnZS9kb2NrZXItY2xpL2RvY2tlci1jbGkuaGFzaAorKysgYi9wYWNrYWdl
L2RvY2tlci1jbGkvZG9ja2VyLWNsaS5oYXNoCkBAIC0xLDMgKzEsMyBAQAogIyBMb2NhbGx5IGNh
bGN1bGF0ZWQKLXNoYTI1NiAgN2I5NTUyNTllMDcwZTgzOTU4NmZhZmY0OTU3Y2U3MTQ4NDM4MGYz
YWZmNWNhZjUxOTQ3MGMxNDQ4ZjllOTE5MiAgZG9ja2VyLWNsaS0yOS4xMC4wLWdvMi50YXIuZ3oK
K3NoYTI1NiAgNjQ3MDFhMWE0YTJkMzkwNmY0MzgwOWNkN2I4NjM2MjQ2ZTczNDMyNzE1ZDFmYjI3
OWMzNWIxOGJjYTBlNGI3NiAgZG9ja2VyLWNsaS0yOS4xMC4xLWdvMi50YXIuZ3oKIHNoYTI1NiAg
MmQ4MWVhMDYwODI1MDA2ZmM4ZjNmZTI4YWE1ZGMwZmZlYjgwZmFmMzI1YjYxMmM5NTUyMjkxNTdi
OGMxMGRjMCAgTElDRU5TRQpkaWZmIC0tZ2l0IGEvcGFja2FnZS9kb2NrZXItY2xpL2RvY2tlci1j
bGkubWsgYi9wYWNrYWdlL2RvY2tlci1jbGkvZG9ja2VyLWNsaS5tawppbmRleCAzMDM0N2M0MjFj
Li5jZmJmNzU5NWI1IDEwMDY0NAotLS0gYS9wYWNrYWdlL2RvY2tlci1jbGkvZG9ja2VyLWNsaS5t
aworKysgYi9wYWNrYWdlL2RvY2tlci1jbGkvZG9ja2VyLWNsaS5tawpAQCAtNCw3ICs0LDcgQEAK
ICMKICMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjCiAKLURPQ0tFUl9DTElfVkVSU0lPTiA9IDI5LjEw
LjAKK0RPQ0tFUl9DTElfVkVSU0lPTiA9IDI5LjEwLjEKIERPQ0tFUl9DTElfU0lURSA9ICQoY2Fs
bCBnaXRodWIsZG9ja2VyLGNsaSx2JChET0NLRVJfQ0xJX1ZFUlNJT04pKQogCiBET0NLRVJfQ0xJ
X0xJQ0VOU0UgPSBBcGFjaGUtMi4wCi0tIAoyLjU2LjEKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290
QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGlu
Zm8vYnVpbGRyb290Cg==
