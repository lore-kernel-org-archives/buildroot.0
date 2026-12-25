Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B1B3606A323
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dlB/BqD0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Fxp57ngt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6944060608;
	Fri, 25 Dec 2026 16:28:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nQoGkFYttePD; Fri, 25 Dec 2026 16:28:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7C3AB60626
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798216088;
	b=IxGMr0uj54zaz6XwGKs5etNi5S1Qh2+WV+5V/URrP+cQiwLZHAoXzB1ExSROaOZcW6T8
	 XBhueMN8cTocKQSx0xeNVySpqspxiYWyNZUAs8FIoLo9TDynYvuhVPtklU7vVRbSE8rMS
	 YK1VdTLEEr7mAor991cCmrKD4CKN4/N2psHetg14fRGGOjWhX4mBDuyqXmMQajgF3D7yT
	 J1Ej+hNuVreETedaCGhXwslXq4cSvkkLCn/H4qfXUyGCnqef5mtulFC4Nv+VKVnJRcRTu
	 ymQJZH2XFwCS62jWKFHIACEuT6/yOvBU2P5gTS3fir7JuHhCUE/2UJH76sYDQTx2NQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798216088;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:MIME-Version:To:Date:Message-ID:In-Reply-To:
	 References:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=+0F5DzQJ9Gq/QMUxc8cU1k6q7URV9e//aqjpfK4hzlo=;
	b=nzksRCKcjru5buUlHiHvG5nKB84cgLkD54zTZ18kdJBUTcytsQDsxPW1BsTIhUxPpd54
	 XcYxEJvuNXxfF5PBVf+KTfhHyKjuwPy84DWtYKUiQmaBTgveT6OuJUXEIEc6623U/mxMy
	 b81W6W8/X7oEaV1hl2IS0exaVCaVls9qzYKozdUQOzq2416YpJT4KtmLvgDH3/A/ErII8
	 0nM1jcDDJ6qJgJMzglujBKBrkO9cG4jSbK29nV3NgCGo2mZ4E/G7b+Y7FzsGe65jvUUAS
	 Z3PfUx02bOagdF2Riz5PoUJXwylWahUpaPw3XEoY5JqIZiQrBKPpi3axH/gkp/C9CRA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798216088;
	bh=+0F5DzQJ9Gq/QMUxc8cU1k6q7URV9e//aqjpfK4hzlo=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=dlB/BqD0L3iV9OhupxxpM86hQ4tuadnpU9mZxeL2JBQkdJC4eRpGSys8MpACpNAgI
	 b6XLD/Lidb91uaXRZFKRfyNhTH64EGwJQRrTBTJe9ZYdYPxC2NbXb82XGAWtLvF01e
	 ASaOJATKYwC+zdmF1eW/M7PPdQGpUQhaeCB4osW8cwa0NfnAI0oYtebj7CCDf0tCIG
	 fqPS8CHwzjm/kV9mTk0L7tzTr2a6jhcLWxlSzuEkLVutiN30G416O1eUYDdEPVkMtM
	 c2K9suwsq3zWfoexyx9xv5hvsCg6SdKvUj052VX/rJJWeqyOxPDPTbeAkrLvFbrPC+
	 WS+L6Jxs6+ylA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7C3AB60626;
	Fri, 25 Dec 2026 16:28:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id F021522B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:28:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D5E2B80980
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:28:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pdwqkJ3_lEPr for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:28:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A00B080A8C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.218
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.218;
 helo=smtpcmd01-sp1.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Fxp57ngt
Received: from smtpcmd01-sp1.aruba.it (smtpcmd01-sp1.aruba.it [62.149.158.218])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A00B080A8C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:28:03 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h89AxronmLOpzh89BxrM27; Fri, 25 Dec 2026 17:28:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798216081; bh=SvrssSt5lhqYk9jxhRj8KtWnrvsdaSmKQv30qzj8Xn0=;
 h=From:Subject:MIME-Version:Content-Type:To:Date;
 b=Fxp57ngteyacV7kssbQJVRsEdwovnbEypJzrACQEtgOas00pTrbEXgAlM9BMTusP3
 DgT03/NLOgNd/QPfv+QxAh88PDBMiPx0F7XXp75qkqlZSMo6HdQPv86Q3B0r2P771A
 n5xVPPl+EpWRdnI3fpjvcH6QDZO0ubYkp/k70xssH90hvQkZjTQw2tqg8c3FEFsMxM
 7IsP3MbtcVjF6yIZkP75jSbkT7knOYsRLXnE2rUCxpSv86qkRKFLd2MHCCrOXxSrih
 sN8+75hUGbUCivx/BrPLuHO+A3SzHg9bhEu6p+cHkvGbkyjcKgZRutfJDRzPEqXA3r
 TD3yAAyP+PelQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 17:27:33 +0100
Message-ID: <179821605125.2553928.8608721032382448917@benettiengineering.com>
In-Reply-To: <179821605125.2553928.1711242401923636066@benettiengineering.com>
References: <179821605125.2553928.1711242401923636066@benettiengineering.com>
X-CMAE-Envelope: MS4xfLfcrIPm40vnQhQTCh7SVAeWXBP6Vws9JbN7ZOTnd3loHPeby/rRmXF48At7MH2a6hgugoGHF3FSA0zd2X9ycC44pxG+20DbAx1fv5zcQHbNuIkMr56p
 /wgzaVaDC0pLHyNCjgLdqPwVKGH0RVy70DwiT4pjumDF62+uE2wgOOrx+55cqoovrt3xCpT/VYYguBCV/Kwfn3XA1gvA28LlNcjb+XvGaPLJ4Bxxio4i97DL
 3ZjqHuFjSgD/oeCJ56rWSZX0DFme1hy+JaUrVPH82sVuYCLIo9xz1zF2m47tnC8YFltEMzDc7LvVVdubzQIjFDrd4m3/+pmS+8+zjS1pIsHq5QMpmiZyC/vg
 whbAx9MG3gSC/Qw64uhRXlLTmg7L+08G3yrR4m7Vakv9Bcbf2x8=
Subject: [Buildroot] [PATCH v3 2/2] package/rpi-rgb-led-matrix: update to
 latest git version (2025-12-22)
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

RnJvbTogSi4gTmV1c2Now6RmZXIgPGoubmV1c2NoYWVmZXJAZ214Lm5ldD4KClNpbmNlIHRoZSBs
YXN0IHVwZGF0ZSwgbWFueSBvcGVuIHB1bGwgcmVxdWVzdHMgd2VyZSBtZXJnZWQuCgpDb21taXQg
bG9nOiBodHRwczovL2dpdGh1Yi5jb20vaHplbGxlci9ycGktcmdiLWxlZC1tYXRyaXgvY29tcGFy
ZS9mNTU3MzZmNzU5NWIuLi5jYjZlZjNhZGY2NDMKCk5vdGFibHksIHRoZSBweXRob24tcmdibWF0
cml4IG1vZHVsZSBub3cgcmVxdWlyZXMgdGhlIEltYWdpbmcuaCBoZWFkZXIKZnJvbSBweXRob24t
cGlsbG93J3MgaW50ZXJuYWwgQyBsaWJyYXJ5LCBsaWJJbWFnaW5nLiBQYXNzIGl0cyBkaXJlY3Rv
cnkKdGhyb3VnaCBDRkxBR1MuCgpTaWduZWQtb2ZmLWJ5OiBKLiBOZXVzY2jDpGZlciA8ai5uZXVz
Y2hhZWZlckBnbXgubmV0PgpbR2l1bGlvOiBhZGQgdGhlIGxpYkltYWdpbmcgaW5jbHVkZSBwYXRo
LCBmaXggdHlwbyBpbiBjb21taXQgbG9nXQpTaWduZWQtb2ZmLWJ5OiBHaXVsaW8gQmVuZXR0aSA8
Z2l1bGlvLmJlbmV0dGlAYmVuZXR0aWVuZ2luZWVyaW5nLmNvbT4KLS0tCiBwYWNrYWdlL3B5dGhv
bi1yZ2JtYXRyaXgvQ29uZmlnLmluICAgICAgICAgICAgICAgICB8IDEgKwogcGFja2FnZS9weXRo
b24tcmdibWF0cml4L3B5dGhvbi1yZ2JtYXRyaXguaGFzaCAgICAgfCAyICstCiBwYWNrYWdlL3B5
dGhvbi1yZ2JtYXRyaXgvcHl0aG9uLXJnYm1hdHJpeC5tayAgICAgICB8IDYgKysrKy0tCiBwYWNr
YWdlL3JwaS1yZ2ItbGVkLW1hdHJpeC9ycGktcmdiLWxlZC1tYXRyaXguaGFzaCB8IDIgKy0KIHBh
Y2thZ2UvcnBpLXJnYi1sZWQtbWF0cml4L3JwaS1yZ2ItbGVkLW1hdHJpeC5tayAgIHwgMiArLQog
NSBmaWxlcyBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvcGFja2FnZS9weXRob24tcmdibWF0cml4L0NvbmZpZy5pbiBiL3BhY2thZ2UvcHl0aG9u
LXJnYm1hdHJpeC9Db25maWcuaW4KaW5kZXggMzJmZDZkMTkxYS4uNjg1MWUwYzJjNiAxMDA2NDQK
LS0tIGEvcGFja2FnZS9weXRob24tcmdibWF0cml4L0NvbmZpZy5pbgorKysgYi9wYWNrYWdlL3B5
dGhvbi1yZ2JtYXRyaXgvQ29uZmlnLmluCkBAIC01LDYgKzUsNyBAQCBjb25maWcgQlIyX1BBQ0tB
R0VfUFlUSE9OX1JHQk1BVFJJWAogCWRlcGVuZHMgb24gQlIyX1RPT0xDSEFJTl9IQVNfVEhSRUFE
UyAgIyBycGktcmdiLWxlZC1tYXRyaXgKIAlkZXBlbmRzIG9uICFCUjJfU1RBVElDX0xJQlMgICMg
cnBpLXJnYi1sZWQtbWF0cml4CiAJc2VsZWN0IEJSMl9QQUNLQUdFX0hPU1RfUFlUSE9OX0NZVEhP
TgorCXNlbGVjdCBCUjJfUEFDS0FHRV9QWVRIT05fUElMTE9XCiAJc2VsZWN0IEJSMl9QQUNLQUdF
X1JQSV9SR0JfTEVEX01BVFJJWAogCiBjb21tZW50ICJweXRob24tcmdibWF0cml4IG5lZWRzIGEg
dG9vbGNoYWluIHcvIEMrKywgdGhyZWFkcywgZHluYW1pYyBsaWJyYXJpZXMiCmRpZmYgLS1naXQg
YS9wYWNrYWdlL3B5dGhvbi1yZ2JtYXRyaXgvcHl0aG9uLXJnYm1hdHJpeC5oYXNoIGIvcGFja2Fn
ZS9weXRob24tcmdibWF0cml4L3B5dGhvbi1yZ2JtYXRyaXguaGFzaAppbmRleCAxNzUwODFlYjVk
Li43ZjEwNDBhZWRhIDEwMDY0NAotLS0gYS9wYWNrYWdlL3B5dGhvbi1yZ2JtYXRyaXgvcHl0aG9u
LXJnYm1hdHJpeC5oYXNoCisrKyBiL3BhY2thZ2UvcHl0aG9uLXJnYm1hdHJpeC9weXRob24tcmdi
bWF0cml4Lmhhc2gKQEAgLTEsMyArMSwzIEBACiAjIExvY2FsbHkgY29tcHV0ZWQKLXNoYTI1NiAg
OWE2ZGE1YjBhZDczMDg4M2E1ZmExOGFmYzU5YjEyOTdiNGIwNWViNTgxYzJjMTRhZTUwYTM1ODMy
OTZhNGJlZCAgcHl0aG9uLXJnYm1hdHJpeC1mNTU3MzZmNzU5NWJjMDI4NDUxNjU4OTk2ZWVkZWE5
NzQyNjg4YmJjLnRhci5negorc2hhMjU2ICAyNWYzMTQ4MWQ0ZjI4MTUxOGE5MWNmNjJkNGMzNDcz
ZDVkMTA2N2VjMDcxZDk5NjY1MGNmNDA4ODVjMzhiM2E3ICBweXRob24tcmdibWF0cml4LWNiNmVm
M2FkZjY0Mzg4MjYwMzcwODk2Mjk0MWM2OGU4MWMxOTVlZTQudGFyLmd6CiBzaGEyNTYgIDgxNzdm
OTc1MTMyMTM1MjZkZjJjZjYxODRkOGZmOTg2YzY3NWFmYjUxNGQ0ZTY4YTQwNDAxMDUyMWI4ODA2
NDMgIENPUFlJTkcKZGlmZiAtLWdpdCBhL3BhY2thZ2UvcHl0aG9uLXJnYm1hdHJpeC9weXRob24t
cmdibWF0cml4Lm1rIGIvcGFja2FnZS9weXRob24tcmdibWF0cml4L3B5dGhvbi1yZ2JtYXRyaXgu
bWsKaW5kZXggMmJkNWJjOTdiNy4uMmFmODc0MmY0MiAxMDA2NDQKLS0tIGEvcGFja2FnZS9weXRo
b24tcmdibWF0cml4L3B5dGhvbi1yZ2JtYXRyaXgubWsKKysrIGIvcGFja2FnZS9weXRob24tcmdi
bWF0cml4L3B5dGhvbi1yZ2JtYXRyaXgubWsKQEAgLTUsMTQgKzUsMTYgQEAKICMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjCiAKICMgV2hlbiB1cGRhdGluZyB0aGUgdmVyc2lvbiwgcGxlYXNlIGFsc28g
dXBkYXRlIHJwaS1yZ2ItbGVkLW1hdHJpeAotUFlUSE9OX1JHQk1BVFJJWF9WRVJTSU9OID0gZjU1
NzM2Zjc1OTViYzAyODQ1MTY1ODk5NmVlZGVhOTc0MjY4OGJiYyAgIyAyMDI0LTA4LTE4CitQWVRI
T05fUkdCTUFUUklYX1ZFUlNJT04gPSBjYjZlZjNhZGY2NDM4ODI2MDM3MDg5NjI5NDFjNjhlODFj
MTk1ZWU0CiBQWVRIT05fUkdCTUFUUklYX1NJVEUgPSAkKGNhbGwgZ2l0aHViLGh6ZWxsZXIscnBp
LXJnYi1sZWQtbWF0cml4LCQoUFlUSE9OX1JHQk1BVFJJWF9WRVJTSU9OKSkKIFBZVEhPTl9SR0JN
QVRSSVhfTElDRU5TRSA9IEdQTC0yLjAKIFBZVEhPTl9SR0JNQVRSSVhfTElDRU5TRV9GSUxFUyA9
IENPUFlJTkcKIFBZVEhPTl9SR0JNQVRSSVhfSU5TVEFMTF9TVEFHSU5HID0gWUVTCiBQWVRIT05f
UkdCTUFUUklYX1NFVFVQX1RZUEUgPSBzZXR1cHRvb2xzCiBQWVRIT05fUkdCTUFUUklYX1NVQkRJ
UiA9IGJpbmRpbmdzL3B5dGhvbgotUFlUSE9OX1JHQk1BVFJJWF9ERVBFTkRFTkNJRVMgPSBob3N0
LXB5dGhvbi1jeXRob24gcnBpLXJnYi1sZWQtbWF0cml4CitQWVRIT05fUkdCTUFUUklYX0RFUEVO
REVOQ0lFUyA9IGhvc3QtcHl0aG9uLWN5dGhvbiBweXRob24tcGlsbG93IHJwaS1yZ2ItbGVkLW1h
dHJpeAorUFlUSE9OX1JHQk1BVFJJWF9FTlYgPSBcCisJQ0ZMQUdTPSIkKFRBUkdFVF9DRkxBR1Mp
IC1JJChTVEFHSU5HX0RJUikvdXNyL2luY2x1ZGUvbGliSW1hZ2luZyIKIAogIyBHZW5lcmF0ZSBi
aW5kaW5ncyB3aXRoIGN5dGhvbgogZGVmaW5lIFBZVEhPTl9SR0JNQVRSSVhfQ1lUSE9OCmRpZmYg
LS1naXQgYS9wYWNrYWdlL3JwaS1yZ2ItbGVkLW1hdHJpeC9ycGktcmdiLWxlZC1tYXRyaXguaGFz
aCBiL3BhY2thZ2UvcnBpLXJnYi1sZWQtbWF0cml4L3JwaS1yZ2ItbGVkLW1hdHJpeC5oYXNoCmlu
ZGV4IGVlNmM1MGRlZTAuLmI3ZWIzMGRlMDIgMTAwNjQ0Ci0tLSBhL3BhY2thZ2UvcnBpLXJnYi1s
ZWQtbWF0cml4L3JwaS1yZ2ItbGVkLW1hdHJpeC5oYXNoCisrKyBiL3BhY2thZ2UvcnBpLXJnYi1s
ZWQtbWF0cml4L3JwaS1yZ2ItbGVkLW1hdHJpeC5oYXNoCkBAIC0xLDMgKzEsMyBAQAogIyBMb2Nh
bGx5IGNvbXB1dGVkOgotc2hhMjU2ICA5YTZkYTViMGFkNzMwODgzYTVmYTE4YWZjNTliMTI5N2I0
YjA1ZWI1ODFjMmMxNGFlNTBhMzU4MzI5NmE0YmVkICBycGktcmdiLWxlZC1tYXRyaXgtZjU1NzM2
Zjc1OTViYzAyODQ1MTY1ODk5NmVlZGVhOTc0MjY4OGJiYy50YXIuZ3oKK3NoYTI1NiAgMjVmMzE0
ODFkNGYyODE1MThhOTFjZjYyZDRjMzQ3M2Q1ZDEwNjdlYzA3MWQ5OTY2NTBjZjQwODg1YzM4YjNh
NyAgcnBpLXJnYi1sZWQtbWF0cml4LWNiNmVmM2FkZjY0Mzg4MjYwMzcwODk2Mjk0MWM2OGU4MWMx
OTVlZTQudGFyLmd6CiBzaGEyNTYgIDgxNzdmOTc1MTMyMTM1MjZkZjJjZjYxODRkOGZmOTg2YzY3
NWFmYjUxNGQ0ZTY4YTQwNDAxMDUyMWI4ODA2NDMgIENPUFlJTkcKZGlmZiAtLWdpdCBhL3BhY2th
Z2UvcnBpLXJnYi1sZWQtbWF0cml4L3JwaS1yZ2ItbGVkLW1hdHJpeC5tayBiL3BhY2thZ2UvcnBp
LXJnYi1sZWQtbWF0cml4L3JwaS1yZ2ItbGVkLW1hdHJpeC5tawppbmRleCA1OTNiYzk2YjVkLi4x
ZDVjZmJlMTNlIDEwMDY0NAotLS0gYS9wYWNrYWdlL3JwaS1yZ2ItbGVkLW1hdHJpeC9ycGktcmdi
LWxlZC1tYXRyaXgubWsKKysrIGIvcGFja2FnZS9ycGktcmdiLWxlZC1tYXRyaXgvcnBpLXJnYi1s
ZWQtbWF0cml4Lm1rCkBAIC01LDcgKzUsNyBAQAogIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMKIAog
IyBXaGVuIHVwZGF0aW5nIHRoZSB2ZXJzaW9uLCBwbGVhc2UgYWxzbyB1cGRhdGUgcHl0aG9uLXJn
Ym1hdHJpeAotUlBJX1JHQl9MRURfTUFUUklYX1ZFUlNJT04gPSBmNTU3MzZmNzU5NWJjMDI4NDUx
NjU4OTk2ZWVkZWE5NzQyNjg4YmJjCitSUElfUkdCX0xFRF9NQVRSSVhfVkVSU0lPTiA9IGNiNmVm
M2FkZjY0Mzg4MjYwMzcwODk2Mjk0MWM2OGU4MWMxOTVlZTQKIFJQSV9SR0JfTEVEX01BVFJJWF9T
SVRFID0gJChjYWxsIGdpdGh1YixoemVsbGVyLHJwaS1yZ2ItbGVkLW1hdHJpeCwkKFJQSV9SR0Jf
TEVEX01BVFJJWF9WRVJTSU9OKSkKIFJQSV9SR0JfTEVEX01BVFJJWF9MSUNFTlNFID0gR1BMLTIu
MAogUlBJX1JHQl9MRURfTUFUUklYX0xJQ0VOU0VfRklMRVMgPSBDT1BZSU5HCi0tIAoyLjQ3LjMK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJv
b3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVp
bGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
