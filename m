Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB2A606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sdRNE9yE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XmC3jnPq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AFCF060720;
	Sat, 26 Dec 2026 20:07:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6XezN1MwEHIX; Sat, 26 Dec 2026 20:07:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9CCDA60617
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315653;
	b=UKE2ZIdbzGZEv+8O9PONRTRP6CwWCKph5pNhltYBrlIClZPc7IhjXaBNRdvclRUkLDzL
	 z2Myv2S1DWmNlnMnfFOVrLbRq4XgRbOY22LTAEF/z3Yd5R035PpiMb5Ydn5IHCy/XnkoW
	 Px4nrfAEG43WCjV2X+RridZSNU2UNRrbqHg5mIJj8haj8ODw30FGeaWwaZf57AmUieJ1C
	 2GEcQ+vBmspmKSS3Ep2/4txaaBkrf+t22STmI75LoGNdfWztyioNgV18FBTfr9yYotuX7
	 rjsGi/G9gF9vs4wwxfucjJ0BX9d9XmInse5uNb0B7G6lKczXxv9xDKHUELbARZk12YQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315653;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=4NybiOSA/5+LyINUEbPYrKNOLXjhNqQDWw0qWRAO7iQ=;
	b=jSR+gSqBuuFG8oD48JVMaCI5r8pfi4NkW1LyAs5ONvgmw9Xamefoi/h5AEpsa5O66BUE
	 Sa46fFb8Z0Oi/qb7fm+u3h7bgpYOV9U+E0xGN2WBVhPSsdB/ArezqvAbytgh74CzX2s0z
	 Dsi4+MrQfiEQO9g8gXmbTesePzoDsKgVxanjggj9+48rjHov1cMKJ2fS1g3o9hur62IbN
	 3cur2v308i4nnYwNhUih138a67Am/QETYbKite1wWdSgfwwbt0THF7zjZQCtzdx0tfXHA
	 RFadZmdM86eYiu01v+4giTOV98p2hexVU8KM0v9i0R1RrvsGaYhFTi99mwczQAAB4uA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315653;
	bh=4NybiOSA/5+LyINUEbPYrKNOLXjhNqQDWw0qWRAO7iQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sdRNE9yEe59IyM1/nacTkZtHISJD6u4cZLFnnOT+EaSgndXjhuavGIvYLeNANYVQ5
	 7btCGfTLvsDHL0pPHz+pFwrswgo//9tcA+mhyRnjnerph2iL2b3PIKVD/qfCfYF9FZ
	 w0A0wOPHGTuWwhLsHNHv9N/+J79jQ6XNpSS09/BlY2oNogBauE6me/SlmLT9Ch3Wp1
	 GrA42qPwOjOZ3SPqsVMuAmEisug6xfkMv+OISuAUfF7dHW/+DDbTi8YhqlmlfQ6WZP
	 XtZimjJkzEFEMDrO5iwBpLVgtD/UXGF9+pY4OtC+b/NNch4f5ICYMxKn+7Bf8kaTwn
	 /zmiJnk3bhknA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9CCDA60617;
	Sat, 26 Dec 2026 20:07:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F33DCD1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F0AC740087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M1mlOY49Jb9f for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:07:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 0B4F340082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XmC3jnPq
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0B4F340082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:30 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY38xHzV1bYILhY38xi1Br; Sat, 26 Dec 2026 21:07:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315650; bh=wjjwq0Chh0RwugqoS2iKxe6C1S6wKWXY75RaF8wT5Cw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=XmC3jnPqeSFSUtDWbmB63t2gfTDW7e0hz9unTB7nQF7KxUF0Qw55eTYx1/eau8Txj
 01Lte/QMGHHN5SfxDkn26YLtVV0IvaNG+ykme5Os5qYqVHMGeZ+ZBkOh4YWhUwGKAx
 V+IegEYjDOw39Z4j74UMo1l4kWYIKGnx1+ySWVto3TWbx6RwO8FN4KHM9iTsVtgCVU
 ekFwlXCDnign2RB6kOXWvKrGVjg2zwnuxT7/u5tck4tBXEUPzQepnuzOMTKD7GEKXL
 ufSYh+uMR6WetxVM/mxZQUgQWfCCaQ06hXdo/2XfWMEs2DJt+hJIMBZomdXjbEVg5o
 6k9QFcuFPipzQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261126160839.1277903-1-dario.binacchi@amarulasolutions.com>
References: <20261126160839.1277903-1-dario.binacchi@amarulasolutions.com>
Message-ID: <179831565059.1338684.15792944050624091212@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:07:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKw8UGHX1jtUdQwpEf+a8JdvALwW4nPh+tXDD92Fahrd9W2r0MMy6QQrbE6z1+A0dEZG52UW4i2FrwXRmlNZ6MDqq8QjLMFhvUcqcqjiSiLTWQp9S0Lf
 4UttF1l+PH41FVnAu0IZDWCvlgecjM+jLMIpNaSFOgE0YqnQitdEbjBBaTF8WAos8Gewh4jOBtJVYn0AE4KFOAlvDtx96I05AKicltXo/qX3j+tTgjp+AoqL
 LE1jReNKJ1XlbZRskAGRoj2Le7zYLojxWB11YMbJ1HAzJA5Tj4InweX2LVBlGz3v
Subject: Re: [Buildroot] [PATCH v2] package/qt6/qt6base: add support for
 extra configure options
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRGFyaW8sCgo+ICsjIE11c3QgYmUgbGFzdCBzbyBjYW4gb3ZlcnJpZGUgYWxsIG9wdGlvbnMg
c2V0IGJ5IEJ1aWxkcm9vdAoKSSB0cmllZCAtREZFQVRVUkVfbWltZXR5cGU9T0ZGIHRvZ2V0aGVy
IHdpdGgKLURRVF9RTUFLRV9ERVZJQ0VfT1BUSU9OUz10ZXN0LiBUaGUgZmVhdHVyZSBmbGFnIGNv
bWVzIHRocm91Z2gsIGJ1dApxdDZiYXNlLm1rIGFwcGVuZHMgaXRzIG93biBRVF9RTUFLRV9ERVZJ
Q0VfT1BUSU9OUyBsYXRlci4gSeKAmWQgbGVhdmUgdGhhdApvcmRlcmluZyBpbnRhY3QgYW5kIGRy
b3AgdGhlIGNvbW1lbnQuCgpJcyBkaXNhYmxpbmcgTUlNRSBzdXBwb3J0IHRoZSBvbmx5IHVzZSBj
YXNlIHNvIGZhcj8gQSBkZWRpY2F0ZWQgb3B0aW9uCndvdWxkIGxldCBwYWNrYWdlcyB0aGF0IG5l
ZWQgaXQgZXhwcmVzcyB0aGF0IGRlcGVuZGVuY3kuIEhvdyB3b3VsZCB0aGV5CmRvIHRoYXQgd2l0
aCBhIGZyZWUtZm9ybSBvdmVycmlkZT8KCkJlc3QgcmVnYXJkcwpHaXVsaW8KX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlz
dApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFp
bG1hbi9saXN0aW5mby9idWlsZHJvb3QK
