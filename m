Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D80C606A31A
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 16:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=E+0FikxZ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sairon.cz header.i=@sairon.cz header.a=rsa-sha256 header.s=google header.b=AlGgbwIf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 59B1940968;
	Wed,  2 Dec 2026 16:46:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qhkZknTmxClt; Wed,  2 Dec 2026 16:46:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 828B9408FD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796229972;
	b=EUzom6R3PFOtq3lZHn5aDtd3nVRGEXcGQHjJLyg5H7KxURIdFjPJejVp1RxA6A99ux5K
	 23j0BxsB4+bQz5vEE9ZDM8mhuAAebbVDYP/6ntkksKTRnQYGoAGRoJ5ig3ilwB5SF1lcV
	 s9Nae0UDydGM3CF9A2QVsKAZGtyV7Bb8flJI45Hssl8IvdQmvGjRLHfHVesu4jRH6//30
	 NXkw7SUg8Pn8xCIRSJEbIbULNtWIzgiog6uLWCDG2ZYKCkUAxtEmIINsbpv3xKraie1nX
	 HCWmDfTd4IjYA1qihDj7ohP4ZAOgA8nMsNEJJnb/PABp54daQaizoD2tdOY33UQ0Icg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796229972;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=DT0IalOnYT/igOO8blcTad43oU++uyWoC9EZKuVfa5U=;
	b=Q/YrHJrVWgIHRV1ruBriRvPXd0hHnF7TNX8sD5ESvahI78iQi2d+qA6fo/CItvI1/785
	 0A6JzuEj7H9pSejCBljKTO5bQvYVD4Dn4+82to/fiapw5i1EbHNLXpcLPbg6F+g+0HGfD
	 zFYMkevLEwrOrde8FPYlc6SG8e1+w4CJfVJ1VMVqEXq06ONTUlqCXC9ruWXGkNXFPmfP5
	 uzZO9mRBvy/tlWDAp5tcPl79ZqQTJduEOgG/U7r0qz6mD9zwYjEDDAaPwM9X04zkR3iCL
	 3+ARkF+0WCutjw9oilOJwNktRIoz+tqQp/P1kv+aRxTh/azjSutiyWCzn2FC2aVisMA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796229972;
	bh=DT0IalOnYT/igOO8blcTad43oU++uyWoC9EZKuVfa5U=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=E+0FikxZt7EPNCoDvosbgIkPnlll9/q/uDfEsRTyi4HDr15htGc/HHYuG74PgyOcw
	 zizjQk3+IlHDGgYVt8MFO/MwTYU9ssu8l8D5Lx3ejQ5jDK2E7XFDYLmCY/MHgePfY8
	 prZzXb7Q3iMLk1TuZx9qvtReRUSUBqlT3Z+ojjQwEqc+toyLfMABvuRtz4aHzNFqfE
	 Bc7UnSCo8bUhpYAeQ/5FrBTlrRZ5UMfTyhu3EZ43O7q1pozOr/aI/UY7TPOfzXqjcQ
	 L+RGyxZa/kQlkjSnZ6jTRljHxN7hGA66bJfGjHt/ZNBV86M5Xyf0lhNmTkXFnGpJQO
	 zSqUYGKcywmxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 828B9408FD;
	Wed,  2 Dec 2026 16:46:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E66314C2
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 16:46:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CD14A80FB0
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 16:46:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pEys4nVFJyuk for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 16:46:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A039180E63
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=sairon@sairon.cz; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=sairon.cz
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sairon.cz header.i=@sairon.cz header.a=rsa-sha256
 header.s=google header.b=AlGgbwIf
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A039180E63
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 16:46:09 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso16261255e9.2
 for <buildroot@buildroot.org>; Wed, 02 Dec 2026 08:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sairon.cz; s=google; t=1796229968; x=1796834768; darn=buildroot.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Vbl+9rq5O+tP+gL9O8RB2ntCpzIhOloTLtett6BnXr4=;
 b=AlGgbwIf/fjEQq6nCCNFimu5uZ8vALvt/ONnUaIsO/JV/R4GCbpuNyLRp/JlKE9iLQ
 FsiLmFP5if+bJFMUlHtrcFKvyY2jYbRkUoopChnSjY6gEfTFonfnvrg8OEjO1G5lZ6Pk
 AGvSQsni0+hFKK0VU6dRzEHdzAYaFBos0M+ynaW1D7WwHfPvE4w2pHWB+UqAZ5SSn/lH
 wWPWc928nhRCSDnimjmdLa1O1m4l0eoQGjKPV//9mbGxP7eMiu4Mg3kAMZQeLhwIxmYM
 tEiFu0G5apoD3sVxGjyBprOhyfG/3T8n1ZrncFu6R/3z6RHg4hdwj2HnIOHNpmBPF0tM
 T6ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796229968; x=1796834768;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Vbl+9rq5O+tP+gL9O8RB2ntCpzIhOloTLtett6BnXr4=;
 b=oVmnM5tQztPASkoyLnUERojwRyU5xlp2jLQpnyNXTwXIXssF8I1X+hQI/b+zo1bk3g
 xt3JGPXv2jBVmHuovl1e6ch1f8Bso8P25ApAeoWEL1f8u+QdEn3XEEkIAWre8nvXhqFD
 mNkt4EbpxhlFvQLeTXf+In+G0DGGgMMIKTL31lQBa6fAjFWjh9X6vkhbDBaXY9YpM3iv
 LMLVHuasyzySUorKoPfIhThJbu5+QYqvQAOmC3AQ0Ftd5HN4bV4+oebkbumUMK4HU0h5
 yi7bvXYrSBwJBep9UNhJUxb6gM8PPoH+6i9bQy50MxPTCtcGUHTTzZSDIdskwVp4gggv
 RAvw==
X-Gm-Message-State: APuU4Z+sD+Q4jqypjm0QqBGhXuMo6KEKX45i7ZqDq5JM+kiI2TNFTmtq
 cXTF0waYau3iz2gXOLyObFpuTulXc7fZ1e85FZoappyNMyQNhe/1LznMVtNSL3AStJr4tgg/4mP
 PyiTm
X-Gm-Gg: AZFdTZeNcS/5UZLBYyLcQwBle4+GYTeRz/xze1KTGUXh787nbJgw/3vibb80ezLfEkL
 TNBs9WOfAYkVRNQgOig47LUQtcqcA+s1lj6GAAKuQ+KF4sQy6zmguVYrekLxrvmop0l1ijGwF/0
 legmTD8+kKMi0Fg2wDvOQT5KvOvn/Q3ZhcUl3NPnXJokw+LUk75ynTCAuM08V9uVDcFL+1NsIuF
 6iCAs/VGCQMVrrbwvBCrtlb9Qk7HsA6EhNWJqEB7yUOLdmfE9p4L+pHn73F/9MJ/lMVotsWw6oH
 AGR9SESw2KQrT40Dxmdlgx0lTr7CdMSyYZ/6/L+vaQj5W0QOXK9Y9GkSHB8C26mWPmFaG2rLk9K
 aqRRmdNtHI3pnPX+p8HzqeDxoEshHqXd7BQHCYDU8yio2Gn/24UnEhJhcTUJGTCO6pQVbjideFR
 dHRbH3BAZN2kg3iCq15PAsCy6v6d79R6M9oz30ZostsV7iYqnzRVVCDYLhUN+fb7HJ3Wsph1mLX
 lYCTa5bomA5nBLOA9OniKhaTmfydV6dFOST3gpS73rSGMih6Um/ZINrqaQa8NQztYqx6mv43Rzj
 FxgN2dDri3GW+eDWhfJ+rkJIfvwwss2QyBMTkaxfcB5NHpSFNO86mlHKeAzZJrK9myL1x8lKBwg
 TBI5pPDHgLygZMpvPYurNMbwRe/tc6Lh9w91QIr8=
X-Received: by 2002:a05:600d:9:b0:4bb:aa4f:c025 with SMTP id
 5b1f17b1804b1-4bbaa4fc0f1mr401085165e9.1.1796229967563; 
 Wed, 02 Dec 2026 08:46:07 -0800 (PST)
Received: from krabice.siamese-palermo.ts.net
 ([2a02:8308:5084:6400:9c5f:33da:d2c3:ec96])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61f558sm80413748f8f.58.2026.12.02.08.46.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 08:46:06 -0800 (PST)
From: =?UTF-8?q?Jan=20=C4=8Cerm=C3=A1k?= <sairon@sairon.cz>
To: buildroot@buildroot.org
Cc: =?UTF-8?q?Jan=20=C4=8Cerm=C3=A1k?= <sairon@sairon.cz>,
 Christian Stewart <christian@aperture.us>
Date: Wed,  2 Dec 2026 17:46:03 +0100
Message-ID: <20261202164603.3778320-1-sairon@sairon.cz>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/runc: security bump to version 1.5.3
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rml4ZXMgdGhlIGZvbGxvd2luZyBzZWN1cml0eSBpc3N1ZToKCi0gQ1ZFLTIwMjYtMTE5MTAxOiBo
b3N0IGRpcmVjdG9yeSBiaW5kLW1vdW50ZWQgcmVhZC13cml0ZSBpbnRvIHRoZQogIGNvbnRhaW5l
ciBvbiByZXN0b3JlLCBkdWUgdG8gY3JhZnRlZCBzeW1saW5rcyBjb25mdXNpbmcgQ1JJVSBleHRl
cm5hbAogIG1vdW50IG5hbWVzCiAgaHR0cHM6Ly9naXRodWIuY29tL29wZW5jb250YWluZXJzL3J1
bmMvc2VjdXJpdHkvYWR2aXNvcmllcy9HSFNBLWcyYzMtajhnMy03Z3B3CgpJbiBhZGRpdGlvbiwg
MS41LjMgZml4ZXMgYSBudW1iZXIgb2YgbW91bnQtcmVsYXRlZCBidWdzLiBGb3IgZGV0YWlscywK
c2VlIHRoZSByZWxlYXNlIG5vdGVzOgoKaHR0cHM6Ly9naXRodWIuY29tL29wZW5jb250YWluZXJz
L3J1bmMvcmVsZWFzZXMvdGFnL3YxLjUuMwoKU2lnbmVkLW9mZi1ieTogSmFuIMSMZXJtw6FrIDxz
YWlyb25Ac2Fpcm9uLmN6PgotLS0KIHBhY2thZ2UvcnVuYy9ydW5jLmhhc2ggfCAyICstCiBwYWNr
YWdlL3J1bmMvcnVuYy5tayAgIHwgMiArLQogMiBmaWxlcyBjaGFuZ2VkLCAyIGluc2VydGlvbnMo
KyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvcGFja2FnZS9ydW5jL3J1bmMuaGFzaCBi
L3BhY2thZ2UvcnVuYy9ydW5jLmhhc2gKaW5kZXggYjY2ZDA2YTU1Zi4uZTg0NmU2MGNiZCAxMDA2
NDQKLS0tIGEvcGFja2FnZS9ydW5jL3J1bmMuaGFzaAorKysgYi9wYWNrYWdlL3J1bmMvcnVuYy5o
YXNoCkBAIC0xLDMgKzEsMyBAQAogIyBMb2NhbGx5IGNvbXB1dGVkCi1zaGEyNTYgIGI1YWY0NDg2
NGE4MzBjNzAzMmNmNGE3MmVmYTBjNmQ0NGY3MDE4NzNkOTUwN2IxMjdiZTMxYWQ0ZDFkNDJmZjMg
IHJ1bmMtMS41LjItZ28yLnRhci5negorc2hhMjU2ICAyMmUzZTI5ZTkzYzcxYjlkNTZjYWE5NWZl
ZDY2YjY0NDhkZDJkYjI4MjEyOTA2N2VhZDk4N2IyMDAzODM3ZDFhICBydW5jLTEuNS4zLWdvMi50
YXIuZ3oKIHNoYTI1NiAgNTUyYTczOWMzYjI1NzkyMjYzZjczMTU0MjIzOGI5MmY2ZjhkMDdlOWE0
ODhlYWUyN2U2YzQ2OTAwMzhhODI0MyAgTElDRU5TRQpkaWZmIC0tZ2l0IGEvcGFja2FnZS9ydW5j
L3J1bmMubWsgYi9wYWNrYWdlL3J1bmMvcnVuYy5tawppbmRleCA0Y2ZiNjU2YzgxLi45NzU0Nzhm
ODBkIDEwMDY0NAotLS0gYS9wYWNrYWdlL3J1bmMvcnVuYy5taworKysgYi9wYWNrYWdlL3J1bmMv
cnVuYy5tawpAQCAtNCw3ICs0LDcgQEAKICMKICMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjCiAKLVJV
TkNfVkVSU0lPTiA9IDEuNS4yCitSVU5DX1ZFUlNJT04gPSAxLjUuMwogUlVOQ19TSVRFID0gJChj
YWxsIGdpdGh1YixvcGVuY29udGFpbmVycyxydW5jLHYkKFJVTkNfVkVSU0lPTikpCiBSVU5DX0xJ
Q0VOU0UgPSBBcGFjaGUtMi4wLCBMR1BMLTIuMSAobGlic2VjY29tcCkKIFJVTkNfTElDRU5TRV9G
SUxFUyA9IExJQ0VOU0UKLS0gCjIuNTYuMQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRy
b290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWls
ZHJvb3QK
