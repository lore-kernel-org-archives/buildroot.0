Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78EBF606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 09:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=p3Y51GKY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oW0a5oeP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4DDD740698;
	Tue, 22 Dec 2026 09:45:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XCagSPhxzLux; Tue, 22 Dec 2026 09:45:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0E0B740694
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797932708;
	b=MiK+E5L/NvIdLp998jiZrTutlIyb3p6SCEDrCClhH7t+2lGQ68JTtm90+CHTNaoGRy0n
	 tcDMDYOuO6a7jFbhCj9lg30jsEIRifvysV2hT9mE4gTM++ThQoBqkNWQPbAif3ftOP5fY
	 Itg5fGFPhErObS4lcjtPG0pTRLrpw7Hr2nCdWJ4mmikeuS2yviVs3VEGR1I8BfoUpZB5U
	 Ptza7QSlB8VyZKm41Cl+CbUR9pnbiggUw2KtKjOk8z/KBIOxJ+ez/Bcj1jzihujDDmizl
	 QI0ckkRooFft1bZSBlJ9Xrl7dP6Txow+y5+dB+SCDL1ZxeRcP66geoQ7i8m+4HJPlZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797932708;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:To:Cc:
	 Content-Type:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To:Sender;
	bh=xtEz6RtIGLJbJ0qkWuDjx9UeefEEcUcpeYSiKTkfFCg=;
	b=XGmsx6mZkIm1SknPdprBdhWMe0I5h5gC7rAtB+EeofDOMQWkOKU2pAFf+FTnt7r51hNo
	 Xp9LxHRuPBhGY7dVPY7UeXB1wD3AOgUSxVTKoYeszRHVcC0wOAwozTgfgSMZtcFYSHwp1
	 e556iKQpxkUDZdLuDxYDfemFMs6cNJxU8go66nwlFDGaMLZ4GqRveEATLJe1o1ETbbITw
	 9DbyVE/Xa3KXOZpDZdp+Hme2Qa+dtysNpQam8/j7jDvMCSxohnbm9FAZ3p79KtTwMBc3l
	 MytagqyUP2ZWnGbOXta3vVaeDlFSSCpd0t2GEFJ3d17hi7YiByotyO35nli4YCrh+EQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797932708;
	bh=xtEz6RtIGLJbJ0qkWuDjx9UeefEEcUcpeYSiKTkfFCg=;
	h=From:Date:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=p3Y51GKYvaAOlwBmc+NRc7nmhwjoErZzblQTuNXNoKPbd9hLzjvw3hC8o4LBh1UZX
	 Tnj73ZUCSTPP4BzjmU2PhEbR9e5ijgxjLURET6Iw0jgy5tB07tDhGfGBZyHIxHzgtk
	 QPCnxrW6Y10AO4NQP78rgGvZB/UmiPDXvp3eXFpPBj+JXNIYPR1IlJOpBTNwiXw5tD
	 SZRd7HhoziUMhNNkGbOpaaazT58IqBaOYX2t8oh542pYZqu8fCLu9xMjENYSef9trC
	 FwvgdMSRkoLNeNUpM6jlfyDTERMUrttmbN6ZYGlYIBOGSrUWaT+/RLBm5nCDNOrdzZ
	 7/DstYp+EOFsg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0E0B740694;
	Tue, 22 Dec 2026 09:45:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E0E6BF4
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 09:45:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F357280E03
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 09:45:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6YRjnqZAxflf for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 09:45:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BD63180DF9
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::536"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::536; helo=mail-ed1-x536.google.com;
 envelope-from=janne.m.heikkinen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=oW0a5oeP
Received: from mail-ed1-x536.google.com (mail-ed1-x536.google.com
 [IPv6:2a00:1450:4864:20::536])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BD63180DF9
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 09:45:02 +0000 (UTC)
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-6d2903075dbso500014a12.3
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 01:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797932701; x=1798537501; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U7MaKPrCKmFAp7lHUByjfJVv2mUJh11jbgt2ZygsxQQ=;
 b=oW0a5oePwi6L3Y4vhLRw+34nuhK8xDssd6KBZn+RhDlUe7KIhOaAkxtH42ni+z2c8d
 S5M0baiKhVVq+B6CDYMJk3n2odb42ez5oCq5nAz0c+/1C6NHv69T7c9OfYpZrB3IRmja
 R244nhGaUzDdLXFQeBR17mTckT/yQrmEfjccYrHLT07a6FUbLuT8Lvu1JdWt8m6crqFz
 YkAiGuvnD3qDjhFAXSDZ8DC5uMnAQb5csW/YVV7qTUKr2G0crSzgHwn/kSQAhnwyy1SI
 IUHBUTn3LkVCRy+1YcXHXHtgryjeFaVC+/1bSQz81qOylQpK1CSNWmZnyVDUrsPTLyZU
 UiGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797932701; x=1798537501;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=U7MaKPrCKmFAp7lHUByjfJVv2mUJh11jbgt2ZygsxQQ=;
 b=Lif4Y8gT/hjmeymxWrB7KUrZC6QtHjTQYmmYI+BP+kdaXlUxLPsvILkpYGelI4jFqJ
 XIyc8Cg9Sqj25ooaa+m47/rv6gl3xjizU4JLP5MiL//+5RzTsP15yTahERjgKbW996Ue
 iP8enD9n5Ecbt1GlCYGSC0RkYxsBHCzfetFo89hRXENH5WN+2EVn5OdxykA3+BarOGmT
 nUy/10JJedmzt5ShC2lB14G95/KRd2q36DkQs7Z7WbzzVTwXlAdmON8FTDhuH/iKmHzZ
 QhDT/gCbNdOlmFm6vZZma5ZB1187pLhwFwSjHOKU/IEPDz3zjjt174b8ITsj0HRhDnWT
 ppdQ==
X-Gm-Message-State: AB4q+uE+AdKEyW6fCX1aY6ZtywutTekr2QPX707bFQbnnV0XV2fAqRpT
 dEHmeyB4NrHNIursfJ3leSTNXCgzEXDHHdART4x9TS6YXrTfIZwWmGIZlg5GkOSHOP0VuGUMK1d
 x2IkAjZUtzhLtb9LfLYHYWSf1GdGRl6I+RjFH+NU=
X-Gm-Gg: AZFdTZdbW+DRUD2Otj+RjXQXN2omMMfoVWbimbSs5FTPuX7/+D0Y/+j7jr9u1MMJNpf
 89q5QVyRDHB6oOIyuCyPIrDq/f05I08shF+pXnzQwe9AOTSXUbcJi2Opd3Xpq8A7WmWHMDDrwDF
 2KPF1Gd83DeswBhuA3rYmxWINdqOkNHUPq5RWWbjd4HZrkqxccdBv57pAJem/GRpAH2SPI9GA11
 SsuOiL4iyQib8zv5ObsjT6jUaXSbMC1AAPeBegUG4rFUl3v83wVkDuyRgT9otk+60P1sZrijol4
 WA7cLT4PedeQOWxUOZt0dvTLzSgU8Ju8PFtlhDlRdWoSoIGee00jRURunEPbxIB7vOc1iVZLv9H
 wFoI+gODOjFn1+QCV5PZqo8aME4CnAXjbq5Uoc7jhoJ6vo1E5YYBZkRgGBdh30eok9uzwu3D0UN
 FINAGApvZdfcd3Kr4=
X-Received: by 2002:a05:6402:cd8b:20b0:6c7:7391:74c3 with SMTP id
 4fb4d7f45d1cf-6d2ffabd028mr566117a12.19.1797932700604; Tue, 22 Dec 2026
 01:45:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Janne Heikkinen <janne.m.heikkinen@gmail.com>
Date: Tue, 22 Dec 2026 11:44:49 +0200
X-Gm-Features: Aa3M54q6iD0IocvTu0Kw5d9u-eQ1uJo5C8QPlxKWpUaxRs601ABtRgIZJG9yKKQ
Message-ID: <CAMEJZcFqiiP8YujNxkNXsvvuLSJKBkSey-Tg_=JnJeDmyFniXg@mail.gmail.com>
To: Buildroot <buildroot@buildroot.org>
Cc: Janne Heikkinen <janne.m.heikkinen@gmail.com>, 
 "giulio.benetti@benettiengineering.com"
 <giulio.benetti@benettiengineering.com>
Content-Type: multipart/mixed; boundary="000000000000f36153066335d3c9"
Subject: [Buildroot] [PATCH 1/1] Add ne10 fork which is maintaned for
 Buildroot
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000f36153066335d3c9
Content-Type: multipart/alternative; boundary="000000000000f36151066335d3c7"

--000000000000f36151066335d3c7
Content-Type: text/plain; charset="UTF-8"

Hi all,

I'm trying to send this with Gmail as I had problems in getting "git
send-email"
to work with Ubuntu 26.04 LTS.

BR,

Janne Heikkinen

--000000000000f36151066335d3c7
Content-Type: text/html; charset="UTF-8"

<div dir="ltr"><div><div>Hi all,<br><br>I&#39;m trying to send this with Gmail as I had problems in getting &quot;git send-email&quot;<br></div><div>to work with Ubuntu 26.04 LTS.</div><div><br></div>BR,<br><br></div>Janne Heikkinen</div>

--000000000000f36151066335d3c7--

--000000000000f36153066335d3c9
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0001-Add-ne10-fork-which-is-maintaned-for-Buildroot.patch"
Content-Disposition: attachment; 
	filename="0001-Add-ne10-fork-which-is-maintaned-for-Buildroot.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mxyimv4y0>
X-Attachment-Id: f_mxyimv4y0

RnJvbSA0MjhkMzE1NGY4NGI1ZTFlNDNmN2JiOTA5YWMyNTczMWRlNGU1OGZmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBKYW5uZSBIZWlra2luZW4gPGphbm5lLm0uaGVpa2tpbmVuQGdt
YWlsLmNvbT4KRGF0ZTogVHVlLCAyMiBEZWMgMjAyNiAxMDo1MjoyOCArMDIwMApTdWJqZWN0OiBb
UEFUQ0ggMS8xXSBBZGQgbmUxMCBmb3JrIHdoaWNoIGlzIG1haW50YW5lZCBmb3IgQnVpbGRyb290
CgpOZXcgZm9yayBjYW4gYmUgZm91bmQgZnJvbToKCmh0dHBzOi8vZ2l0aHViLmNvbS9qYW1zZTEw
MS9OZTEwCgpGaXJzdCBtYWludGVuYW5jZSByZWxlYXNlIHZlcnNpb24gaXMgdjEuMi4xLWJyMSwg
aWUuICJicjEiIGlzIGFkZGVkCnRvIG9yaWdpbmFsIHZlcnNpb24gc3RyaW5nLgoKU2lnbmVkLW9m
Zi1ieTogSmFubmUgSGVpa2tpbmVuIDxqYW5uZS5tLmhlaWtraW5lbkBnbWFpbC5jb20+Ci0tLQog
REVWRUxPUEVSUyAgICAgICAgICAgICB8ICAzICsrKwogcGFja2FnZS9uZTEwL0NvbmZpZy5pbiB8
IDIyICsrKysrKysrKysrKysrKysrKwogcGFja2FnZS9uZTEwL25lMTAuaGFzaCB8ICAzICsrKwog
cGFja2FnZS9uZTEwL25lMTAubWsgICB8IDUxICsrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKwogNCBmaWxlcyBjaGFuZ2VkLCA3OSBpbnNlcnRpb25zKCspCiBjcmVhdGUg
bW9kZSAxMDA2NDQgcGFja2FnZS9uZTEwL0NvbmZpZy5pbgogY3JlYXRlIG1vZGUgMTAwNjQ0IHBh
Y2thZ2UvbmUxMC9uZTEwLmhhc2gKIGNyZWF0ZSBtb2RlIDEwMDY0NCBwYWNrYWdlL25lMTAvbmUx
MC5tawoKZGlmZiAtLWdpdCBhL0RFVkVMT1BFUlMgYi9ERVZFTE9QRVJTCmluZGV4IGVmMzkwZGI3
NjcuLmZlZjZhODc2YzIgMTAwNjQ0Ci0tLSBhL0RFVkVMT1BFUlMKKysrIGIvREVWRUxPUEVSUwpA
QCAtMTYzOSw2ICsxNjM5LDkgQEAgRjoJcGFja2FnZS9zeXNyZXBvLwogTjoJSmFuIFBlZGVyc2Vu
IDxqcEBqcC1lbWJlZGRlZC5jb20+CiBGOglwYWNrYWdlL3ppcC8KIAorTjoJSmFubmUgSGVpa2tp
bmVuIDxqYW5uZS5tLmhlaWtraW5lbkBnbWFpbC5jb20+CitGOglwYWNrYWdlL25lMTAvCisKIE46
CUphcmVkIEJlbnRzIDxqYXJlZC5iZW50c0Byb2Nrd2VsbGNvbGxpbnMuY29tPgogRjoJcGFja2Fn
ZS9saWJ2aXJ0LwogCmRpZmYgLS1naXQgYS9wYWNrYWdlL25lMTAvQ29uZmlnLmluIGIvcGFja2Fn
ZS9uZTEwL0NvbmZpZy5pbgpuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAwLi4w
ZDczODNkNGZjCi0tLSAvZGV2L251bGwKKysrIGIvcGFja2FnZS9uZTEwL0NvbmZpZy5pbgpAQCAt
MCwwICsxLDIyIEBACitYMWNvbmZpZyBCUjJfUEFDS0FHRV9ORTEwX0FSQ0hfU1VQUE9SVFMKKwli
b29sCisJZGVmYXVsdCB5IGlmIEJSMl9hYXJjaDY0CisJZGVmYXVsdCB5IGlmIEJSMl9hcm0gJiYg
QlIyX0FSTV9DUFVfTUFZQkVfSEFTX05FT04KKworY29uZmlnIEJSMl9QQUNLQUdFX05FMTAKKwli
b29sICJuZTEwIgorCWRlcGVuZHMgb24gQlIyX1BBQ0tBR0VfTkUxMF9BUkNIX1NVUFBPUlRTCisJ
aGVscAorCSAgVGhlIE5lMTAgcHJvamVjdCBoYXMgYmVlbiBzZXQgdXAgdG8gcHJvdmlkZSBhIHNl
dCBvZiBjb21tb24sCisJICB1c2VmdWwgZnVuY3Rpb25zIHdoaWNoIGhhdmUgYmVlbiBoZWF2aWx5
IG9wdGltaXplZCBmb3IgdGhlCisJICBBUk0gYW5kIEFBcmNoNjQgQXJjaGl0ZWN0dXJlIGFuZCBw
cm92aWRlIGNvbnNpc3RlbnQgd2VsbAorCSAgdGVzdGVkIGJlaGF2aW9yIHRoYXQgY2FuIGJlIGVh
c2lseSBpbmNvcnBvcmF0ZWQgaW50bworCSAgYXBwbGljYXRpb25zLiBDIGludGVyZmFjZXMgdG8g
dGhlIGZ1bmN0aW9ucyBhcmUgcHJvdmlkZWQgZm9yCisJICBib3RoIGFzc2VtYmxlciBhbmQgTkVP
TiBpbXBsZW1lbnRhdGlvbnMuCisKKwkgIGh0dHA6Ly9wcm9qZWN0bmUxMC5naXRodWIuaW8vTmUx
MC8KKworCSAgQnVpbGRyb290IHVzZXMgbWFpbnRlbmFuY2UgZm9yayBvZiBOZTEwIHdoaWNoIGNh
biBiZSBmb3VuZAorCSAgZnJvbSBoZXJlOgorCisJICBodHRwczovL2dpdGh1Yi5jb20vamFtc2Ux
MDEvTmUxMApkaWZmIC0tZ2l0IGEvcGFja2FnZS9uZTEwL25lMTAuaGFzaCBiL3BhY2thZ2UvbmUx
MC9uZTEwLmhhc2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwMC4uN2MwYmIx
NjM2YwotLS0gL2Rldi9udWxsCisrKyBiL3BhY2thZ2UvbmUxMC9uZTEwLmhhc2gKQEAgLTAsMCAr
MSwzIEBACisjIExvY2FsbHkgY2FsY3VsYXRlZAorc2hhMjU2ICBkYzc4NGU4M2M1YmYwNTQ3M2M3
NDU1OTM5ZWFkYzVmZTg3OTgwNTM3MjU4NTNiOTI5NDI4NTAwNzcxNWJiNzRiICBuZTEwLTEuMi4x
LWJyMS50YXIuZ3oKK3NoYTI1NiAgZWI0ODA0MWM4ZTBhZDU1NmNmNzJmMmE2ZWZmODljODkzYWE1
NzAyYmJhNGUxNjNjYTc3OThjY2UwN2U2YzU1ZSAgZG9jL0xJQ0VOU0UKZGlmZiAtLWdpdCBhL3Bh
Y2thZ2UvbmUxMC9uZTEwLm1rIGIvcGFja2FnZS9uZTEwL25lMTAubWsKbmV3IGZpbGUgbW9kZSAx
MDA2NDQKaW5kZXggMDAwMDAwMDAwMC4uYjZkZGY5NzAxZgotLS0gL2Rldi9udWxsCisrKyBiL3Bh
Y2thZ2UvbmUxMC9uZTEwLm1rCkBAIC0wLDAgKzEsNTEgQEAKKyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjCisjCisjIG5lMTAKKyMKKyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjCisKK05FMTBfVkVSU0lP
TiA9IDEuMi4xLWJyMQorTkUxMF9TSVRFID0gJChjYWxsIGdpdGh1YixqYW1zZTEwMSxOZTEwLHYk
KE5FMTBfVkVSU0lPTikpCitORTEwX0xJQ0VOU0UgPSBCU0QtMy1DbGF1c2Ugb3IgQXBhY2hlLTIu
MAorTkUxMF9MSUNFTlNFX0ZJTEVTID0gZG9jL0xJQ0VOU0UKK05FMTBfSU5TVEFMTF9TVEFHSU5H
ID0gWUVTCisKK05FMTBfQ09ORl9PUFRTID0gXAorCS1ER05VTElOVVhfUExBVEZPUk09T04gXAor
CS1ETkUxMF9CVUlMRF9FWEFNUExFUz1PRkYgXAorCS1ETkUxMF9CVUlMRF9VTklUX1RFU1Q9T0ZG
IFwKKwktRE5FMTBfTElOVVhfVEFSR0VUX0FSQ0g9JChpZiAkKEJSMl9hYXJjaDY0KSxhYXJjaDY0
LGFybXY3KQorCitpZmVxICgkKEJSMl9JTlNUQUxMX0xJQlNURENQUCkseSkKK05FMTBfQ09ORl9P
UFRTICs9IC1ETkUxMF9FTkFCTEVfRFNQPU9OCitlbHNlCitORTEwX0NPTkZfT1BUUyArPSAtRE5F
MTBfRU5BQkxFX0RTUD1PRkYKK2VuZGlmCisKK2lmZXEgKCQoQlIyX1NUQVRJQ19MSUJTKSwpCitO
RTEwX0NPTkZfT1BUUyArPSBcCisJLURORTEwX0JVSUxEX1NIQVJFRD1PTgorZW5kaWYKKworIyBU
aGUgcGFja2FnZSBkb2VzIG5vdCBoYXZlIGFueSBpbnN0YWxsIHRhcmdldCwgc28gaGF2ZSB0byBw
cm92aWRlCisjIElOU1RBTExfU1RBR0lOR19DTURTIGFuZCBJTlNUQUxMX1RBUkdFVF9DTURTLgor
CitpZmVxICgkKEJSMl9TVEFUSUNfTElCUyksKQorZGVmaW5lIE5FMTBfSU5TVEFMTF9TVEFHSU5H
X1NIQVJFRF9MSUIKKwljcCAtZHBmICQoQEQpL21vZHVsZXMvbGliTkUxMCouc28qICQoU1RBR0lO
R19ESVIpL3Vzci9saWIvCitlbmRlZgorZW5kaWYKKworZGVmaW5lIE5FMTBfSU5TVEFMTF9TVEFH
SU5HX0NNRFMKKwljcCAtZHBmICQoQEQpL2luYy9ORTEwKmggJChTVEFHSU5HX0RJUikvdXNyL2lu
Y2x1ZGUvCisJY3AgLWRwZiAkKEBEKS9tb2R1bGVzL2xpYk5FMTAuYSAkKFNUQUdJTkdfRElSKS91
c3IvbGliLworCSQoTkUxMF9JTlNUQUxMX1NUQUdJTkdfU0hBUkVEX0xJQikKK2VuZGVmCisKK2lm
ZXEgKCQoQlIyX1NUQVRJQ19MSUJTKSwpCitkZWZpbmUgTkUxMF9JTlNUQUxMX1RBUkdFVF9DTURT
CisJY3AgLWRwZiAkKEBEKS9tb2R1bGVzL2xpYk5FMTAqLnNvKiAkKFRBUkdFVF9ESVIpL3Vzci9s
aWIvCitlbmRlZgorZW5kaWYKKworJChldmFsICQoY21ha2UtcGFja2FnZSkpCi0tIAoyLjUzLjAK
Cg==
--000000000000f36153066335d3c9
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--000000000000f36153066335d3c9--
