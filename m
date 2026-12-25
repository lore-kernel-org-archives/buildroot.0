Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7418606A31F
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WuppO3Tm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aM7hHPq4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 79B7E408E3;
	Fri, 25 Dec 2026 16:28:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OczYO1OKyPET; Fri, 25 Dec 2026 16:28:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A681140961
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798216085;
	b=Iucf6wUW1fpwivrTdeGtE8+yFTryJNhlzpaNempiPqc9aEAh+69MjwxasW7Tggbh85Ey
	 zURyqpp2dDKeI/AcoNBaCaHBG1oDmBJeyXfxe1iB1cukMnkH8bOw478/4scImOCgFQyAT
	 JjhagLbn+lh2TvoBD4QwgG1DQGH5xRJ3fQkWPewctHjwk/yspoLzUhl3ADTK4LrnCe4z1
	 bbWhDz5lCVVBu3vmXh+Mk5C3PwOezcfTCUSGkzof5BzHUp4Z9varta5m+rZ3bPk9ggP58
	 SF3G1iHM62g8G6faqSw63jWHNrpp7fZD8FzepL1NPG968jpEUFjRhC0EQd1MXYMY9VA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798216085;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:MIME-Version:To:Date:Message-ID:In-Reply-To:
	 References:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=XwJvFo45crSFbMgEvBXGGgAqpciwDgw1YLr4XHOj4WE=;
	b=fs4Rvg1gI2zXiF5/aheihxf+f4b0tCEQ+StHg52ruXx/Y1q1CskAMFyJaUK93J1LgzYW
	 IH/2BEpNCQYVnEbtQBhel9jecJSz5ebQ6+tHn2MXtgxB8LAiuCtGVMRqCoKrINtQrYpaK
	 6Bxmv1nRyE5eqTIfmPxp9uphWo9VgZuhPJhYKcamg12/QddOK30SyqRp0PmAhhm9JafAG
	 utmMqIU+n58DiWkwHF0JtE4k8xxYYj4pe89qNQQQ2MJ3t9FlsmYV5d8r6/e4hZ4F44xIL
	 aoZQWQMMcUuZA+73Vdyre7uIoIM8kt8QIFrxiChqLnkR47JAx9x4fUuT6C4AD6Kxldg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798216085;
	bh=XwJvFo45crSFbMgEvBXGGgAqpciwDgw1YLr4XHOj4WE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=WuppO3TmK7/rfw+FIgRYr1JE4zWAlIMG54q+uTp302pjqMsnTwycf32CT7F18xuFI
	 mCE9OmLyf/paJ9b2TgT3NN//cTxMW5jFGN2VX3Rb/2CU23ZfEOBUNvHQgx7976dLPh
	 062kfTeqFZdGT0MFaOSj0sPEogytFicp5PN3/AQB/F9paguejRXPEc0LBO/fo1Afs1
	 VLDV8BOn5avnzCa3ET30tnON/zi1cLyOKs0dojNwRaA6GM9OihHidD4C1qpaZRAurk
	 D9LpU8AESzRwTL2EM60q6K0GpQ1VPPwq31JuF/xp/xJ6iRILrFjB5fta7/c3T6CeGg
	 V7TACtDbPD5gQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A681140961;
	Fri, 25 Dec 2026 16:28:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3665622B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:28:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2873380A84
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:28:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ryTsTzsbE88y for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:28:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0944380980
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.218
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.218;
 helo=smtpcmd01-sp1.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=aM7hHPq4
Received: from smtpcmd01-sp1.aruba.it (smtpcmd01-sp1.aruba.it [62.149.158.218])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0944380980
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:28:02 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h89AxronmLOpzh89AxrM1y; Fri, 25 Dec 2026 17:28:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798216081; bh=CLmD9xnr2KMu7CkkxD4wazw4zdM4/y1wLwMUqHQgOls=;
 h=From:Subject:MIME-Version:Content-Type:To:Date;
 b=aM7hHPq4FYlSJ4X6q+GGiB584GFtc+Jnv/rVzOtm1qDhs8HCpw44GXzyl11T0FpUz
 PpvnGRAbeZHPW9WIdboteNE+bebUABN5ZxXTbfmkenT0YmQPnop8NQGXH704ql31KB
 psUH6tEn4oXNLWhLF+WAWNWdRIgZzqDn902GyiGIXGB6daFcfSojgSvwxBBAuHOFmF
 dJLuVfUun0VmDqcoaQfy6x7jvaY0T+o60mzm/c5Ljdwn4KuHv1g6ywXHDDu7p0CYjW
 vGHRcVdQu0DyugXSiIaDVyTB3cOTTjlNTSZcL8XJYBkmRr4UYiEjSWG5FQY65ZsCgO
 c/S8EaYM6Dw3Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 17:27:32 +0100
Message-ID: <179821605125.2553928.11439179167405802201@benettiengineering.com>
In-Reply-To: <179821605125.2553928.1711242401923636066@benettiengineering.com>
References: <179821605125.2553928.1711242401923636066@benettiengineering.com>
X-CMAE-Envelope: MS4xfLfcrIPm40vnQhQTCh7SVAeWXBP6Vws9JbN7ZOTnd3loHPeby/rRmXF48At7MH2a6hgugoGHF3FSA0zd2X9ycC44pxG+20DbAx1fv5zcQHbNuIkMr56p
 /wgzaVaDC0pLHyNCjgLdqPwVKGH0RVy70DwiT4pjumDF62+uE2wgOOrx+55cqoovrt3xCpT/VYYguBCV/Kwfn3XA1gvA28LlNcjb+XvGaPLJ4Bxxio4i97DL
 3ZjqHuFjSgD/oeCJ56rWSZX0DFme1hy+JaUrVPH82sVuYCLIo9xz1zF2m47tnC8YFltEMzDc7LvVVdubzQIjFDrd4m3/+pmS+8+zjS1pIsHq5QMpmiZyC/vg
 whbAx9MG3gSC/Qw64uhRXlLTmg7L+08G3yrR4m7Vakv9Bcbf2x8=
Subject: [Buildroot] [PATCH v3 1/2] package/python-pillow: install
 libImaging headers
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Grzegorz Blach <grzegorz@blach.pl>,
 =?utf-8?q?J=2E_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogSi4gTmV1c2Now6RmZXIgPGoubmV1c2NoYWVmZXJAZ214Lm5ldD4KCkFsdGhvdWdoIHB5
dGhvbi1waWxsb3cgaXMgYSBweXRob24gbW9kdWxlLCBpdCBpcyBwYXJ0aWFsbHkgaW1wbGVtZW50
ZWQKaW4gQy4gcHl0aG9uLXJnYm1hdHJpeCAodGhlIHB5dGhvbiBtb2R1bGUgY29ycmVzcG9uZGlu
ZyB0byB0aGUgQysrCmxpYnJhcnkgcnBpLXJnYi1sZWQtbWF0cml4KSBhY2Nlc3NlcyBpbnRlcm5h
bCBzdGF0ZSBvZiBvYmplY3RzIGNyZWF0ZWQKYnkgcHl0aG9uLXBpbGxvdywgdGhyb3VnaCBuYXRp
dmUgY29kZS4gUHJldmlvdXNseSwgcHl0aG9uLXJnYm1hdHJpeAppbmNsdWRlZCBpdHMgb3duIGRl
ZmluaXRpb24gb2Ygc3RydWN0IEltYWdpbmdNZW1vcnlJbnN0YW5jZSAoY2FsbGVkClBpbGxvd0lt
YWdpbmdJbnN0YW5jZSk7IHNpbmNlIGNvbW1pdCBiZjQ1Njc2ICgiUmVmYWN0b3IgYnJva2VuIHVu
c2FmZQpTZXRJbWFnZVBpbGxvdygpIilbMV0gaXQgaW5jbHVkZXMgcGlsbG93J3MgSW1hZ2luZy5o
IHRvIGdldCB0aGUgc3RydWN0CmxheW91dCBhbmQgdWx0aW1hdGVseSB0aGUgb2Zmc2V0IG9mIHRo
ZSAiaW1hZ2UzMiIgbWVtYmVyLiBUaGVyZSBpcyBubwpkaXJlY3QgbGlua2luZywgYm90aCBuYXRp
dmUgbGlicmFyaWVzIGFyZSBsb2FkZWQgaW50byB0aGUgc2FtZSBwcm9jZXNzCmFzIHBhcnQgb2Yg
dGhlaXIgY29ycmVzcG9uZGluZyBQeXRob24gbW9kdWxlcy4KCkR1ZSB0byB0aGlzIG5ldyBkZXBl
bmRlbmN5IG9uIEltYWdpbmcuaCBhbmQgcmVsYXRlZCBoZWFkZXJzIGl0IGlzCm5lY2Vzc2FyeSB0
byBjaGFuZ2UgcHl0aG9uLXBpbGxvdyB0byBpbnN0YWxsIHRoZSBoZWFkZXJzLCBwcmlvciB0bwpi
dW1waW5nIHB5dGhvbi1yZ2JtYXRyaXguCgpTb21lIG9mIHRoZSBoZWFkZXJzIGhhdmUgZ2VuZXJp
YyBuYW1lcyAoTW9kZS5oLCBCaXQuaCksIHNvIGluc3RhbGwgdGhlbQppbiB0aGVpciBvd24gZGly
ZWN0b3J5LCB1c3IvaW5jbHVkZS9saWJJbWFnaW5nLgoKRGViaWFuIG9ubHkgaW5zdGFsbHMgZm91
ciBoZWFkZXJzWzJdLCBidXQgdGhpcyBzZWVtcyBpbnN1ZmZpY2llbnQsCmJlY2F1c2UgSW1hZ2lu
Zy5oIGluY2x1ZGVzIGF0IGxlYXN0IG9uZSBoZWFkZXIgdGhhdCBpcyBub3Qgb24gdGhpcyBsaXN0
CihBcnJvdy5oKS4KClsxXTogaHR0cHM6Ly9naXRodWIuY29tL2h6ZWxsZXIvcnBpLXJnYi1sZWQt
bWF0cml4L2NvbW1pdC9iZjQ1Njc2YWNiOWFhZDNlNDUzODMzYzNhMTMwMzNhYjA2NTBhYmIzClsy
XTogaHR0cHM6Ly9zb3VyY2VzLmRlYmlhbi5vcmcvc3JjL3BpbGxvdy8xMi4wLjAtMS9kZWJpYW4v
cnVsZXMjTDEwNgoKU2lnbmVkLW9mZi1ieTogSi4gTmV1c2Now6RmZXIgPGoubmV1c2NoYWVmZXJA
Z214Lm5ldD4KW0dpdWxpbzogcmViYXNlIG9uIHBpbGxvdyAxMy4wLjAsIGluc3RhbGwgdG8gdXNy
L2luY2x1ZGUvbGliSW1hZ2luZ10KU2lnbmVkLW9mZi1ieTogR2l1bGlvIEJlbmV0dGkgPGdpdWxp
by5iZW5ldHRpQGJlbmV0dGllbmdpbmVlcmluZy5jb20+Ci0tLQogcGFja2FnZS9weXRob24tcGls
bG93L3B5dGhvbi1waWxsb3cubWsgfCAxMCArKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMTAg
aW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL3BhY2thZ2UvcHl0aG9uLXBpbGxvdy9weXRob24t
cGlsbG93Lm1rIGIvcGFja2FnZS9weXRob24tcGlsbG93L3B5dGhvbi1waWxsb3cubWsKaW5kZXgg
MjQwMzUzZWRhMy4uY2VhMWViMGZhNiAxMDA2NDQKLS0tIGEvcGFja2FnZS9weXRob24tcGlsbG93
L3B5dGhvbi1waWxsb3cubWsKKysrIGIvcGFja2FnZS9weXRob24tcGlsbG93L3B5dGhvbi1waWxs
b3cubWsKQEAgLTEyLDYgKzEyLDcgQEAgUFlUSE9OX1BJTExPV19MSUNFTlNFX0ZJTEVTID0gTElD
RU5TRQogUFlUSE9OX1BJTExPV19DUEVfSURfVkVORE9SID0gcHl0aG9uCiBQWVRIT05fUElMTE9X
X0NQRV9JRF9QUk9EVUNUID0gcGlsbG93CiBQWVRIT05fUElMTE9XX1NFVFVQX1RZUEUgPSBzZXR1
cHRvb2xzCitQWVRIT05fUElMTE9XX0lOU1RBTExfU1RBR0lORyA9IFlFUwogCiBQWVRIT05fUElM
TE9XX0RFUEVOREVOQ0lFUyA9IGhvc3QtcGtnY29uZiBweXRob24tcHliaW5kCiBQWVRIT05fUElM
TE9XX0JVSUxEX09QVFMgPSBcCkBAIC04Myw0ICs4NCwxMyBAQCBlbHNlCiBQWVRIT05fUElMTE9X
X0JVSUxEX09QVFMgKz0gLUN6bGliPWRpc2FibGUKIGVuZGlmCiAKKyMgVXNlZCBieSBweXRob24t
cmdibWF0cml4LiBUaGUgaGVhZGVycyBoYXZlIGdlbmVyaWMgbmFtZXMsIHNvIGtlZXAgdGhlbQor
IyBpbiB0aGVpciBvd24gZGlyZWN0b3J5LgorZGVmaW5lIFBZVEhPTl9QSUxMT1dfSU5TVEFMTF9M
SUJJTUFHSU5HX0hFQURFUlMKKwkkKElOU1RBTEwpIC1kIC1tIDA3NTUgJChTVEFHSU5HX0RJUikv
dXNyL2luY2x1ZGUvbGliSW1hZ2luZworCSQoSU5TVEFMTCkgLW0gMDY0NCAkKEBEKS9zcmMvbGli
SW1hZ2luZy8qLmggXAorCQkkKFNUQUdJTkdfRElSKS91c3IvaW5jbHVkZS9saWJJbWFnaW5nLwor
ZW5kZWYKK1BZVEhPTl9QSUxMT1dfUE9TVF9JTlNUQUxMX1NUQUdJTkdfSE9PS1MgKz0gUFlUSE9O
X1BJTExPV19JTlNUQUxMX0xJQklNQUdJTkdfSEVBREVSUworCiAkKGV2YWwgJChweXRob24tcGFj
a2FnZSkpCi0tIAoyLjQ3LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3Jn
Cmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
