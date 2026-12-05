Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD836606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 11:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d+r+Bn60;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=EY6vCZse
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D1E582017;
	Sat,  5 Dec 2026 11:06:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Np0kRYuFIf7S; Sat,  5 Dec 2026 11:06:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EDC6C8201C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796468781;
	b=KqTbqlBa5Nj9mwFwKSuLRfJhz6rXQdQjvqEOR8UCOHPI/v0QnH/gAZxJd1YHsFhs68PC
	 BkWRnx+LdxNJvk/dXCTn05ymICb9wUeIy3kDOq1fmBBI56YHnbH5/maCY2aPrcS5msCym
	 2ROmlzr5rnUa/ttXvTL9S3Hfon6a1pbxBil/xFJECsoY54xMFEGpNJLsMiRWhugh4x4ji
	 odQntb9JmLOQhx7LNG+7EgnanWmUn0GrGFSErf5YWXUz6/HkOuJQgVnniCsegpqiQJ/TI
	 YakRSawtEQ2AKUze3GqV+8Q0ZMmES1+W5Cm/MF9zsSB2NxvPgTCBtxToPkadhkOTWjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796468781;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=bxwKlmDdPyLfi42Smv0SoxOJZg2+4ZIP21bNBUaHapA=;
	b=Qwp+9OpkJ88k7wr/bxu1a7vCvyYOb5y6XV/4LPeubFCHHDRGY+r8XLyKt6RD9FnYhaW+
	 EaR+s9uM5i/IOPWsUvNrcSn1StMr2c82PM4R1audSh07G9NplyFvLpD6KZ9TsQqez4JEw
	 Sh9a3sd8h87xaXTv3IkOqT22rh3l2jA3nwCG80ta0B2qgjPrC8d76hwyrBkR/ogYMOCm4
	 2accM2g8sz/gm7hiSIAOCXQdi4J8Ge3TWeWDqNR/L8ziHcoxj3JB7xeLMyTOUZNdCrbis
	 FZALpAqDRykRASKik3wfz4eFNoQXqtzuUYlHgEkUIeLHy8u4Il+PX2dBVIweOs5W3Vg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796468781;
	bh=bxwKlmDdPyLfi42Smv0SoxOJZg2+4ZIP21bNBUaHapA=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=d+r+Bn60gKNjbTSoEr2mXoxewIalY6TF6uURYdNa8foSIKFSFSBTjZPMTITe35HBg
	 dSPOwuXeDd7JWZVMHwpQvNpx7Shw1JCTn3EFOt6Urgpnbpg6LM8mXxxAwvAwr0RmX5
	 MBWrA+2pUMuZyVBFAG8yRHx1YGDkb0AJ3g7gLpE4YqAhUs5jB4S32oMFTLoInQTl/H
	 Rl5DtFYlW9WF+etGhDTzSB/wzwyjb51tl4yFL7Od/+/bVLwkb/sLKJQZ7ykEoDOiun
	 2UxKzPhT5I09DmzIqeZ4i7PCAqmp5+o6+Ao323o6L1ygTqHpAAOrXhTgaorYEYXOA4
	 OrmA37/06+Bng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EDC6C8201C;
	Sat,  5 Dec 2026 11:06:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CE2112FF
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 11:06:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B37F940081
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 11:06:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fh-mz8_TRQXU for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 11:06:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org ABFDD400A7
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=EY6vCZse
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id ABFDD400A7
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 11:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796468773;
 bh=9qw8r9ORTZ/XWkdbYUU0SFOtldxi5qaHGk1TwxbWdSo=;
 h=From:To:Cc:Subject:Date:From;
 b=EY6vCZsejRiku4eSPcr0TMZ7w5c5yy7ms4RSP2pPk6dLCH2Dchkosvq/moD1oR+1C
 X9DdAV8ZpkzWeoM/eS0JuW+nhr9zB8Gr6GVM3/a3nf0X0T5By/xn3Wb/myqvH5IJpN
 BHdr7QwJQcjltElaQHqbc0lgKvlMgneSYoT4ToP+IEM/iW6Uf2b5FfU4kS24jL7PUK
 5spWXXQQisslmT46K+0kT0oCjxfiQPyYwgN0m+WdXrimvtYa5PplhoFTcfhSW/pw4Z
 2vJSpbwr/TlYpZcvJlnGH4RtZf9kgkppTdTM12DjdSnlY9RNHfc9m3geYRNC8Ua6pe
 UgqyxI8/VqELg==
X-KAS-Sym: v3:f51bdf72230551df:tUEqF03qvwCaqdOG83Tt97vKyNyqUAbhkotmOwBfBErIA
 9vC+Ww2yN6s3+ixYrvfqION0xnOAbJJHJgJXF436NxopMMLIBlh5a8zfxh8dSu/8Xt1rxQNTlxv
 tsMn9zKz5apYICcw6zb2V80zaOcRTiv+wIDr15xMinpEw5vGgXJf8hUeOo78ongU/F+jPBvKgpF
 zPg+C0cFe+shSXpnT1Zs6Awg3uopjKKrpjXR3jr7HNjBoIV0/6yiCcdpARcgl3qXm02fq2FKwr/
 hs1uZCcLMtFUotKXlEA1YDwKqffirMvkWCxExiSQsaUWfDS+HsiaqYzNbkcGfQ5/13jQ8psw==:
 U0Of/WUaKKXEJ4U82jsYkE5HzjC1ph0eTe9H0oWS2otIvTfG35A7/yVCz+b3QSvRavtPsrTFfxl
 Japf5X4BLIli+y6rvjCe36VH/RQ3zhIMLWxd6Va/OhKHSsezzQUN/8sbEDZLK/IErkp6pefjXHy
 X9iAunEkHvR0VWMl9P9P0OPB5NTK/7YxtAz96ICHbES8Aa5PKw/WNfB6NQ4w9GMkng7SShina63
 ZQyVYZp9vfCFgob385qMhVYZHop2K/qkkowzP3JYvvemiZPUilxhO//emLUbO8IE2U6aC5WxTfa
 EoE8FkS9iQ8bP7yQamM+TIEyuKCqV+Qn88X+R3+f4cZ8F2vPOGrJz66EqEy18C/AdV9mHV8s6JY
 m/MZoxfPrt81IOkpfUEsUDge1W/zXZltjSCMVrRmWy7IbrNB6ZCHOkiDnqB8HL1u78XgcaMW9gN
 KjR2BC1ngkoaSp0prxQowtbqcnvSj+If3AY47hhXmDYVkbsZuGWxFzgALE0yPw6KX4WA8DlxDnN
 28r88VVPQzGlvQCpgMsAOJeD6ezNyw0IoU5ORpSnegV31x41YMN0F1WWi1a2adL//1bqajKO3nR
 XqgH99L0Q2m0CVs=
Received: from fli4l.lan.fli4l (p54a1b636.dip0.t-ipconnect.de [84.161.182.54])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 789DDA4C58F7;
 Sat,  5 Dec 2026 12:06:13 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:39038)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xZnam-000000006Mv-3V7N;
 Sat, 05 Dec 2026 11:06:13 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Steven Noonan <steven@uplinklabs.net>
Date: Sat,  5 Dec 2026 12:06:13 +0100
Message-ID: <20261205110613.447429-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/hwloc: bump version to 2.16.0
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aHR0cHM6Ly9naXRodWIuY29tL29wZW4tbXBpL2h3bG9jL2Jsb2IvaHdsb2MtMi4xNi4wL05FV1MK
ClVwZGF0ZXMgbGljZW5zZSBoYXNoIGR1ZSB0byB1cHN0cmVhbSBjb21taXQKaHR0cHM6Ly9naXRo
dWIuY29tL29wZW4tbXBpL2h3bG9jL2NvbW1pdC9iZGIzOWMzOWI2OTE1ZWYxOTM3MmNhM2ZiZWRh
MjI2MDlmNTM5ZGJhCgpEaXNhYmxlIGlzYXR0eSBzdXBwb3J0IGZvciBub24tbW11IHN5c3RlbXMg
dG8gZml4IGJ1aWxkIGVycm9yOgoKbHN0b3BvLWFzY2lpLmM6IEluIGZ1bmN0aW9uIOKAmHN0YXJ0
X3BhZ2Vy4oCZOgpsc3RvcG8tYXNjaWkuYzo0NjE6OTogZXJyb3I6IGltcGxpY2l0IGRlY2xhcmF0
aW9uIG9mIGZ1bmN0aW9uIOKAmGZvcmvigJkKIFstV2ltcGxpY2l0LWZ1bmN0aW9uLWRlY2xhcmF0
aW9uXQogIDQ2MSB8ICAgcGlkID0gZm9yaygpOwoKd2hpY2ggd291bGQgYmUgaW50cm9kdWNlZCBi
eSB0aGlzIGJ1bXAgY2F1c2VkIGJ5IHVwc3RyZWFtIGNvbW1pdApodHRwczovL2dpdGh1Yi5jb20v
b3Blbi1tcGkvaHdsb2MvY29tbWl0L2U2OWNlN2MwZjhjMDBmYTliYjMzNWU3M2I0ZDIwNTRjMTNh
M2YyZTUKd2hpY2ggd2FzIGZpcnN0IHJlbGVhc2VkIGluIHZlcnNpb24gMi4xMy4wLgoKU2lnbmVk
LW9mZi1ieTogQmVybmQgS3VobHMgPGJlcm5kQGt1aGxzLm5ldD4KLS0tCkdpdGxhYiBwaXBlbGlu
ZXMgcGFzc2VkOgpodHRwczovL2dpdGxhYi5jb20vYmt1aGxzL2J1aWxkcm9vdC8tL2NvbW1pdHMv
ZmZhNmEwM2M2MzY4YzMzM2I0N2JiYTNmY2UzYWRjODY3MjQyNTQ2OQoKIHBhY2thZ2UvaHdsb2Mv
aHdsb2MuaGFzaCB8IDggKysrKy0tLS0KIHBhY2thZ2UvaHdsb2MvaHdsb2MubWsgICB8IDggKysr
KysrLS0KIDIgZmlsZXMgY2hhbmdlZCwgMTAgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkK
CmRpZmYgLS1naXQgYS9wYWNrYWdlL2h3bG9jL2h3bG9jLmhhc2ggYi9wYWNrYWdlL2h3bG9jL2h3
bG9jLmhhc2gKaW5kZXggMGU1ZGE1MTExMi4uMTQ1ZjA2YzBiZSAxMDA2NDQKLS0tIGEvcGFja2Fn
ZS9od2xvYy9od2xvYy5oYXNoCisrKyBiL3BhY2thZ2UvaHdsb2MvaHdsb2MuaGFzaApAQCAtMSw1
ICsxLDUgQEAKLSMgRnJvbSBodHRwczovL3d3dy5vcGVuLW1waS5vcmcvc29mdHdhcmUvaHdsb2Mv
djIuMTIvCi1zaGExICBiZTk2YTRiNTRkYTkyZmNlMzRlNWM3ZjY4YzcxOWFiNzc4ZTA1OGZhICBo
d2xvYy0yLjEyLjIudGFyLmJ6Mgotc2hhMjU2ICA1NjNlNjFkNzBmZWJiNTE0MTM4YWYwZmFjMzZi
OTc2MjFlMDFhNGFhY2JjYTA3Yjg2ZTdiZDk1Yjg1MDU1YmEwICBod2xvYy0yLjEyLjIudGFyLmJ6
MgorIyBGcm9tIGh0dHBzOi8vd3d3Lm9wZW4tbXBpLm9yZy9zb2Z0d2FyZS9od2xvYy92Mi4xNi8K
K3NoYTEgIDUyOWYzZjQ4YjEyNjcxZDU5OGRlYWI4OGM5OTFlYTIxNjFlOTczMzYgIGh3bG9jLTIu
MTYuMC50YXIuYnoyCitzaGEyNTYgIGFkMDVlYjQ2NmI5MTVhNGYwZTAyMjgxNzNkN2UwOTk3NGFj
Mzg3NjBjMzhkNWI2ZjA2MDI1NGMwNTBmY2ExMmQgIGh3bG9jLTIuMTYuMC50YXIuYnoyCiAjIExv
Y2FsbHkgY29tcHV0ZWQKLXNoYTI1NiAgZDc5YTkzNmE0MmYzYzZjYjdjODM3NWEwMjNkNDNmNDQz
NWY0NjY0ZDNhNWEyZWE2YjQ2MjNjZmY4M2M3ZmMwNiAgQ09QWUlORworc2hhMjU2ICBhN2UwM2Qx
Y2NlZjc5ZjlhNjM2OWY3YjczODUyMzFlMTY1NjMzOWUzMjkyYmJhYzFiNzExMzc4MmQwZDM4NGY0
ICBDT1BZSU5HCmRpZmYgLS1naXQgYS9wYWNrYWdlL2h3bG9jL2h3bG9jLm1rIGIvcGFja2FnZS9o
d2xvYy9od2xvYy5tawppbmRleCBmYzk5OWIzNzUwLi4wYjc2NzExMGQ2IDEwMDY0NAotLS0gYS9w
YWNrYWdlL2h3bG9jL2h3bG9jLm1rCisrKyBiL3BhY2thZ2UvaHdsb2MvaHdsb2MubWsKQEAgLTQs
OCArNCw4IEBACiAjCiAjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIwogCi1IV0xPQ19WRVJTSU9OX01B
Sk9SID0gMi4xMgotSFdMT0NfVkVSU0lPTiA9ICQoSFdMT0NfVkVSU0lPTl9NQUpPUikuMgorSFdM
T0NfVkVSU0lPTl9NQUpPUiA9IDIuMTYKK0hXTE9DX1ZFUlNJT04gPSAkKEhXTE9DX1ZFUlNJT05f
TUFKT1IpLjAKIEhXTE9DX1NPVVJDRSA9IGh3bG9jLSQoSFdMT0NfVkVSU0lPTikudGFyLmJ6Mgog
SFdMT0NfU0lURSA9IGh0dHBzOi8vZG93bmxvYWQub3Blbi1tcGkub3JnL3JlbGVhc2UvaHdsb2Mv
diQoSFdMT0NfVkVSU0lPTl9NQUpPUikKIEhXTE9DX0xJQ0VOU0UgPSBCU0QtMy1DbGF1c2UKQEAg
LTE4LDYgKzE4LDEwIEBAIEhXTE9DX1NFTElOVVhfTU9EVUxFUyA9IGh3bG9jCiAjIHByb3ZpZGVk
IGJ5IGF1dG9jb25mIHJlbGllcyBvbiB3Y2hhcl90LgogSFdMT0NfQ09ORl9FTlYgPSBhY19jdl9w
cm9nX2NjX2M5OT0tc3RkPWdudTk5CiAKK2lmZXEgKCQoQlIyX1VTRV9NTVUpLCkKK0hXTE9DX0NP
TkZfRU5WICs9IGFjX2N2X2Z1bmNfaXNhdHR5PW5vCitlbmRpZgorCiBIV0xPQ19DT05GX09QVFMg
PSBcCiAJLS1kaXNhYmxlLW9wZW5jbCBcCiAJLS1kaXNhYmxlLWN1ZGEgXAotLSAKMi41My4wCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3Qg
bWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRy
b290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
