Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A52B606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 08:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=g/N4peFj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcaF1Lqz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D6556859F1;
	Fri,  4 Dec 2026 08:56:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T9GYrgB4Wf2x; Fri,  4 Dec 2026 08:56:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 17317850F1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796374566;
	b=GmF5W24TSRcl1TIVXaPyaOrriJICfGS7OX4uqGLkiZ0Rik+Y+cUa1OXU9bRs1MEuOhjc
	 zvTV/Ar9AK1WLODaUmMpmy3/AvRbBWixDwwHTHS0tNn2W6WlWRU6z1wrzop631z+Yuqe8
	 yCNe179MKpIzNBw/y4FdND1YrYxnyEdq/nWh+zdqqoA1hs6UPOddZgkQGwqIawj5Ap7gE
	 NUyaJmMLfCDys5bDEYTUmzGbEWUl1qYP6rIC6O5X5rfFsLhnV4XfORkxNDlNSSSTSehnh
	 IKmxkBU0pPrnKVdkK3cEiHN0YN/SPcs7NKEjRWEqjaAyHIY897GlHi/yMuTUUigiBzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796374566;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2YeS9eaeVOVJpFRWMWQhB9Tc+7depI67llmlc/72EDc=;
	b=hUbIbwH6AHVza/cnNKv9iFuOQsE5YQx8rVydruNH1P5MBthaEkCbdsYqG6B1oBH/WLJ2
	 cY5Kgb/w7ycZB/yrBnddzlN4TfORoJ9f+40N2bCIJB4Rux2/j/XuyBH+oD4nBsvkiqvDv
	 kKSrunBGf46Ngme4Q/dcFWhsm79sTdRguf0MtHPBho8w78DejuustKNsxwVV9m9jUFCvM
	 d24w3r+GB7FYG6h6W9n3minKIMBlB5flJimO+MeGNSz+Aj/zj07b8k76RvkZ3TAqYRAG2
	 4KoyYGeZpD1mbQWCLo9Ce036D10gHKwduH4AzuBYerjwCRO8B01F3OB3DMWx2XVt7uA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796374566;
	bh=2YeS9eaeVOVJpFRWMWQhB9Tc+7depI67llmlc/72EDc=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=g/N4peFjAfFgf0xrcRTc/RZKHVfSdPvDUEEXGzjBrIbI165Qy+sXGuu5r4uhQm1gi
	 o6YyHtfng9AhQOHgRVoLkoLsZjGUB9BScFJ54RLUoj1zyOgLpSrzjPnTV3VBDyXc7F
	 u68Rh5acqnF31GfFIJRRn11MOxRtMishz3AzHMn9QHLZGp1kev1jrW8jhEgYQiTERa
	 gj761OkYvUk7PF/bWVUZOMlEOxfV74fpvHNYBAvQK2d2ZZuT+ePQGJJWPGqjyL+JFP
	 qmyIjBmlEYSQMuC61RSLh4ILcWVaTexksWzbOmtvbeXKXuwMaOnR1/dzA74BnKqKAR
	 6PWH0bS5/sFiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 17317850F1;
	Fri,  4 Dec 2026 08:56:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id ACE1B2A8
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:56:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A9DC161678
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:56:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qV0VO8EsKG07 for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 08:56:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8585E61672
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=salvador.joseluis@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=JcaF1Lqz
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8585E61672
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:56:03 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso6216015e9.0
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 00:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796374561; x=1796979361; darn=buildroot.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5TQfUwvVMRY+310KnNdVdk6fWyY34Cn4resqyx3eaEs=;
 b=JcaF1Lqz0ztJlX7bFCZbGHguJMIg+csLqjbqKDDyEeowXN1WW2G+8mGoYE9ALKVQdk
 hcX7FA14/yjrJry7wIfcun9Os3bOSXGIXw0gicNESBKhMj279HaTBAT9bxctpq1owapG
 fUOa0QrFh5tvfg8/RfPY0+l1fvbiNorsgf3eyKPq+nofK8YK2B7XSOzWjbNqW0wmfALt
 9DyKToRBE3fCjhxq41ydCV/dwUg3OPQSTYPWQGbNuDG2HjAaqGYutdeExCRdCQGYBkvh
 2j6qkW+N2QQv4V6Ux8fiEVwEQw58LkJftDU3y6a/s5Mgx0jNN8tbDu+ItJQTlHNLrYfz
 Vlkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796374561; x=1796979361;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5TQfUwvVMRY+310KnNdVdk6fWyY34Cn4resqyx3eaEs=;
 b=mkNAw7ZXnoJJaogOn74WoBZ+piO+oiTz6+S6+ucbopHwVCsoMPm6ydxEv77mhQ1GI+
 y7uR6K8J5p+hleWpFChf6JnpSlLcLiHt67eGQ8zc/iDzXnsB9dEg56zm7nLcsqrfyJUb
 QkbG5oLxkoYgeGOYy0GyV7hA3r+iY2QBVto+jCY3yXcXLNyOfg0HAigG5/eVE+hzC/aC
 ifSKnm81eelNfrOZdhzBoCtjRNSml/Qnq+mXeyvZ3Seqqw0yadmkUSPVchTSGsbYCXM1
 V+xILXKSnHLmlW+KLUy/dpRcFe182GqNPwRCOMyYXIz5yCVCKGNwwZtlLPuSd5Qkz3QZ
 RBQA==
X-Gm-Message-State: APuU4Z+YmAzqvsEaE9RxtVaAXXfPyoEVvUMAKITpVq9ErcTaoi43Whf3
 Fms5U/28xFSVY8NQ/hHrdoUBrlqaA1NEb6X11G/uYO/HZHCdA28tmeAq5rrOHQ==
X-Gm-Gg: AZFdTZdkya69+cFnkM0BlsncwMfCpEvYkzg8WGc/8I2VqYl0tgLvUX2t9oqbJTAIClJ
 u7p2z9U5YY44H0mI2RyfyM9Wn/V9GaL5v7uSxLWDXS4a2Jz6tuaw65tT11/A4sWkk9r2gRb5tte
 pEINWU7vrB/7wXXAwyERdR0azqmn3jVCNPiqWbsgYzSK7c38yF+27JvV+nKBCacIwkuu4/OARFy
 0fPp5rrtNzauk6S2CnzEzQBEcBVMFpI5z29/bnTvpTd/WgAZLbwvEc7ah0gaN4ppRUGFw2MNUCj
 gmlhhODor979PYgO+uqalsbOkD2+Diq9kJwLSk+x7Eiy5Z5uQ25YaqHeZNTJKCb8P0pubqwQqbd
 C0nSfqcjosvP7iwrQIJ2bSHI4ukgwKuqYGjV+PbZZowdcJcb8zxdLAK/Q3ql8R2F6+3LzeHp6I2
 yIvlRC96QDBbe2MIGySwS0Up1em7mlOOiz8JT9eMsiyRKB7GSbnJC/Qnvu0UPHKGKw/CQcmLjdK
 xhFVmYllnP4zbN8rIzMADks0pQLBNFlaCFQpGOVeDXyJYgRt3UPEnfIC5LxmuUtwZYVP742aHqW
 uJ4UYMkrysVwUcF1OaxfeJqoSBoeL0x5MzJTnqihCiKyjvNY4fuY34m/6lArtQfH0nlyDdWua5f
 cTl3N5CPYWvgd62AD7sogrjv+3u4n9o5QRh6LQdHjYlJT+IAtqeeArXoTyx8=
X-Received: by 2002:a05:600c:c163:b0:4a3:5aee:2c25 with SMTP id
 5b1f17b1804b1-4bbeb8d09d6mr24143855e9.31.1796374561322; 
 Fri, 04 Dec 2026 00:56:01 -0800 (PST)
Received: from cuervo.intranet.jlsalvador.online
 (37.85-87-138.dynamic.clientes.euskaltel.es. [85.87.138.37])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbeb6b5fdesm20677335e9.2.2026.12.04.00.56.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 00:56:00 -0800 (PST)
From: =?UTF-8?q?Jos=C3=A9=20Luis=20Salvador=20Rufo?=
 <salvador.joseluis@gmail.com>
To: buildroot@buildroot.org
Cc: =?UTF-8?q?Jos=C3=A9=20Luis=20Salvador=20Rufo?=
 <salvador.joseluis@gmail.com>, Bernd Kuhls <bernd@kuhls.net>
Date: Fri,  4 Dec 2026 09:55:04 +0100
Message-ID: <20261204085503.1085810-2-salvador.joseluis@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/zfs: bump version to 2.4.5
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyByZWxlYXNlIGZpeCB0aGUgYnVpbGQgZXJyb3JzIHdpdGggdGhlIGtlcm5lbCA3LjMuCgpG
b3IgcmVsZWFzZSBub3RlLCBzZWU6Cmh0dHBzOi8vZ2l0aHViLmNvbS9vcGVuemZzL3pmcy9yZWxl
YXNlcy90YWcvemZzLTIuNC41CgpTaWduZWQtb2ZmLWJ5OiBKb3PDqSBMdWlzIFNhbHZhZG9yIFJ1
Zm8gPHNhbHZhZG9yLmpvc2VsdWlzQGdtYWlsLmNvbT4KLS0tCiBwYWNrYWdlL3pmcy96ZnMuaGFz
aCB8IDQgKystLQogcGFja2FnZS96ZnMvemZzLm1rICAgfCAyICstCiAyIGZpbGVzIGNoYW5nZWQs
IDMgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9wYWNrYWdlL3pm
cy96ZnMuaGFzaCBiL3BhY2thZ2UvemZzL3pmcy5oYXNoCmluZGV4IGU1YzUwYWQxNDEuLmQyZTNk
OGNkNmIgMTAwNjQ0Ci0tLSBhL3BhY2thZ2UvemZzL3pmcy5oYXNoCisrKyBiL3BhY2thZ2UvemZz
L3pmcy5oYXNoCkBAIC0xLDUgKzEsNSBAQAotIyBGcm9tIGh0dHBzOi8vZ2l0aHViLmNvbS9vcGVu
emZzL3pmcy9yZWxlYXNlcy9kb3dubG9hZC96ZnMtMi40LjQvemZzLTIuNC40LnNoYTI1Ni5hc2MK
LXNoYTI1NiAgMmEzYzcwZDU1YTM3Y2M3MTYxOGE5NWE2MGU4MWFkNjY1MzAyMDFlYjExOGQzNzc0
MWRjOTJlZmNmODQ4YzhiMSAgemZzLTIuNC40LnRhci5negorIyBGcm9tIGh0dHBzOi8vZ2l0aHVi
LmNvbS9vcGVuemZzL3pmcy9yZWxlYXNlcy9kb3dubG9hZC96ZnMtMi40LjUvemZzLTIuNC41LnNo
YTI1Ni5hc2MKK3NoYTI1NiAgZDY3Yjk0OTJjNDQ1N2UwODI1ZmU5MjY1ZTVhNWZkNGQ3NTYzYjBk
MGE3NWNhOTFlNWJjZjk2NzRmMWQzZGZlYyAgemZzLTIuNC41LnRhci5negogCiAjIEhhc2ggZm9y
IGxpY2Vuc2UgZmlsZXM6CiBzaGEyNTYgIDFmZmI3MGMzM2M0Zjc5ZjA0ZTk0N2ZhY2M1Yzc4NTFm
Mjg5NjA5MjU2YWFjYjQ3ZmMxMTVmNzAwNDI3ZDk1MjAgIExJQ0VOU0UKZGlmZiAtLWdpdCBhL3Bh
Y2thZ2UvemZzL3pmcy5tayBiL3BhY2thZ2UvemZzL3pmcy5tawppbmRleCAwNzE1NTdiZjNlLi4z
MWIxMDdmMjJjIDEwMDY0NAotLS0gYS9wYWNrYWdlL3pmcy96ZnMubWsKKysrIGIvcGFja2FnZS96
ZnMvemZzLm1rCkBAIC00LDcgKzQsNyBAQAogIwogIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMKIAot
WkZTX1ZFUlNJT04gPSAyLjQuNAorWkZTX1ZFUlNJT04gPSAyLjQuNQogWkZTX1NJVEUgPSBodHRw
czovL2dpdGh1Yi5jb20vb3Blbnpmcy96ZnMvcmVsZWFzZXMvZG93bmxvYWQvemZzLSQoWkZTX1ZF
UlNJT04pCiBaRlNfU0VMSU5VWF9NT0RVTEVTID0gemZzCiBaRlNfTElDRU5TRSA9IENEREwKLS0g
CjIuNTYuMQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
YnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xp
c3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
