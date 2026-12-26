Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFB5606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=shEA7/nU;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=WxTGKPHH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1025D405DA;
	Sat, 26 Dec 2026 21:12:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cIZjD-qG3TvV; Sat, 26 Dec 2026 21:12:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7E0B5405BF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798319547;
	b=JFJN6ZXRJCTrwhxeYy+HOTyecRUOmIYEc1/delSnoR6Olk/6uz1s8gpIvGMHw48RPmYE
	 jSlLM7MtYvkxqcg4nYkOQWxMYX8YbWqJDSU8+zmoMo1cSbTOc+Weq8yBPP1TLXbeObrBC
	 zyqRSoKuLGRjOfmXG7/dnvzUcjn3w1i9KkuXdxQ1CcZjFT47VEySybr2U8SaM0h/PG7LS
	 EDvLVvVBi/zh51OtjQWAe10JYxVMIPLM8hby2eBOF83EjBBvm1fJL0I0Yl7mi9YB/HStT
	 aCcfgwnS6UwTzoQJRL27lSmZdOAZBQ6zgNbXMjaAw1fsBYdIKm3mKKZkHYRc9svUAwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798319547;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=muLNtRdXkM1WLhUl5PIXMqBX4Ij+qks9YsZoXrtuE0E=;
	b=NqyYpLr/ujJICGCXpWoYjSL5fYlQGdzWlK2NjYxqt1S+H3z+xS8XoGo6n1YqQNyE+toO
	 aLnwp0R58KxrIrJpeRkbH2HvpxI/iRHXf/eTOJJz7ouZ2eV3PmYUkNqr2X7y8h2kYYTc6
	 mCOBtmeRx8El0QH9RFwe5u4krQ4w68WhzXvINuMBe0iGs2d4rBAU6udk44wTUha8Tiewy
	 NTPyu8W2vu+goLEI0CCW82dgKaB/SpboW9I87F4ScJoRP8hHwWr2T8cRViwrJPd4qq4+V
	 D9ghr1QP5zzqPUJ4w5eERMSm/HHGn1lLo8sNI51T85JQXoUVVcxOxAPQufScSL/kg+g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798319547;
	bh=muLNtRdXkM1WLhUl5PIXMqBX4Ij+qks9YsZoXrtuE0E=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=shEA7/nUfiqDPxIe+MQxL1myo74abOAMU3rjPmmtOoZRwvCFZRAT9acZddmionWVT
	 N7e6BcouxaOSRZSgsWTWckGQlucePFK/yIn2z3XpJtRG7MMOAzmB54Io1R9c5JKYSU
	 Off/xf3H6Fkb4+hr1oiYmK49yCIbwOfxB9nG1LV0XRw+Zs2//TO7rpR6JAuVR+gYfH
	 lWEmOmUsAYjSFee7/1svnvgN6ezFKCFkEpOVBiBOUL+TGcN1ONeSu3+CAZXObw2ebm
	 VrZGMYW0KDJmA4P5JKkE67yZK9UDdGXwoOSpan4G6dpPyTktsH4tVKiktWK4Q3UKUw
	 5USqCEyhdVInQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7E0B5405BF;
	Sat, 26 Dec 2026 21:12:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4337F266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:12:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 34890400C4
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:12:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TjGguwYmEGy9 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:12:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 0EBB1400AA
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b134"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b134; helo=mail-yx1-xb134.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=WxTGKPHH
Received: from mail-yx1-xb134.google.com (mail-yx1-xb134.google.com
 [IPv6:2607:f8b0:4864:20::b134])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0EBB1400AA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:12:24 +0000 (UTC)
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-6825419e42fso252692d50.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798319543; x=1798924343;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=I1ZSHkG/yESW/rW/oUIaNCpDU7tOoeKM9yarb1DtjjA=;
 b=WxTGKPHHXYnq/Tr0lGge5S4r3PtsrXKPyOIGFLMNV1ZI8ijfjSPtyeIEp+RrJjEco2
 rMU2lRTrcwgMA9F+JhfuwCy/KjZj4oEUg0+nckBdTjHxKaJClkTHseE4xsK8aXQyhP2O
 9TkXpk87aAOojpVv1O/sl5UcEjtL4qkUjndKM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798319543; x=1798924343;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=I1ZSHkG/yESW/rW/oUIaNCpDU7tOoeKM9yarb1DtjjA=;
 b=WliYrd8OWHWsjfqkAstn7bMUru5O0mqK3pHx8ViJ/GHTTuD5ubz2Pt7lgGs1N+pcbJ
 6XIHHXxZpTpouLKT7P9VafqYmCOTN6xjaPEm5T+IrOxed4NbigxbznUBmIPLAIeBE25s
 j3Su1LlSbkRiDfXmLN4rOfiTNNmYOHbHlMVmDgHAfdHsezIdzn7mI03MBUz09Js1JIjW
 q1sIAyBGBoRK0p0ltaJPQPXbLGCVjzcKUDeEFgciqndnG7hQtY8AQ3kRv+Z6v9HUZulA
 FuvokmpDMAbr1T6iZh9amqFwDPLlp1FdjTHz1KvDWJJ2CFtRru1mst7fc58N1f7661Hz
 YHtw==
X-Gm-Message-State: AB4q+uGYgngbyXrb+4h8gatfrWPkaGg2oFt2EiOVYhvsIs3YVbP30+eb
 snrdi9D5wykiBWrlmtB3eouAhqql0L1ALAehZPgd/6kInaesfewr5B1UnlOS5h9ccXRs00AZlAa
 ygD4bBMGfMiMqhFYAbWH4xZgW3VS+1bo5YWRZ737ojqsMCXtlHMdszOIHbQ==
X-Gm-Gg: AZFdTZf8c6Ix7QOpIGFLLgGninFTKS3PYY52o5F0X8mmghdx+6mQEXH0eZC6hXNuRku
 jSTFJwcuQWxXZJ4BUiwpX0V7g8vZUPol0a6giu+ZdXKTuSL2JPhy2P2cf0EV1KG/WWNWwLWZ7Ww
 GgIWS1iiXzmxwoAiqv4yuzsbBeg/4qiCdFsTbn+X2WLndBAjc7m8AeD6Pv7GdTB24/Jh1tqVrd0
 1rigadJsOpN7Oxt5iUqlVGd8VxK86y1Drzc9V+us9NRgJ49G/Y0SrYCB9HrZW9N52SQPsj/+tra
 P5ru5MPhULwuiLptYrcX2Mpo7vs0n2Zl4nX2UNnMLczlzMz/DlKYNQymZoQBbmq7ZOUT0y+vNAa
 DzlSdDL0wK50IxBLOkPhFNDly8eY7RApAXHKULo7iRBn0ZZgJce3WSzzdXT3Nt3yBv5NmfSx6Su
 2On30Fs2TK0NZnSQ==
X-Received: by 2002:a05:690e:1287:b0:682:66c:b536 with SMTP id
 956f58d0204a3-6820eb92911mr4105341d50.80.1798319543413; Sat, 26 Dec 2026
 13:12:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126160839.1277903-1-dario.binacchi@amarulasolutions.com>
 <179831565059.1338684.15792944050624091212@benettiengineering.com>
In-Reply-To: <179831565059.1338684.15792944050624091212@benettiengineering.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Sat, 26 Dec 2026 22:12:12 +0100
X-Gm-Features: Aa3M54pP2P-UlTka5J6yeZFW9d_OtzenNUDBmPG7QbdWhZ1zQ-n2SMqMma8Djqg
Message-ID: <CABGWkvrrNGq8NAztSBPg61F4j+HdoH+Q-8aEaoJs19QTcPiaLg@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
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

SGkgR2l1bGlvLAoKT24gU2F0LCBEZWMgMjYsIDIwMjYgYXQgOTowN+KAr1BNIEdpdWxpbyBCZW5l
dHRpCjxnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5naW5lZXJpbmcuY29tPiB3cm90ZToKPgo+IEhp
IERhcmlvLAo+Cj4gPiArIyBNdXN0IGJlIGxhc3Qgc28gY2FuIG92ZXJyaWRlIGFsbCBvcHRpb25z
IHNldCBieSBCdWlsZHJvb3QKPgo+IEkgdHJpZWQgLURGRUFUVVJFX21pbWV0eXBlPU9GRiB0b2dl
dGhlciB3aXRoCj4gLURRVF9RTUFLRV9ERVZJQ0VfT1BUSU9OUz10ZXN0LiBUaGUgZmVhdHVyZSBm
bGFnIGNvbWVzIHRocm91Z2gsIGJ1dAo+IHF0NmJhc2UubWsgYXBwZW5kcyBpdHMgb3duIFFUX1FN
QUtFX0RFVklDRV9PUFRJT05TIGxhdGVyLiBJ4oCZZCBsZWF2ZSB0aGF0Cj4gb3JkZXJpbmcgaW50
YWN0IGFuZCBkcm9wIHRoZSBjb21tZW50LgoKWW91IGFyZSByaWdodCwgUVRfUU1BS0VfREVWSUNF
X09QVElPTlMgaXMgYXBwZW5kZWQgbGF0ZXIgYW5kIG11c3Qgbm90CmJlIG92ZXJyaWRkZW4sIHNp
bmNlIHRoZSBsaW51eC1idWlsZHJvb3QtZysrIG1rc3BlYyByZWxpZXMgb24gaXQuCkkgd2lsbCBk
cm9wIHRoZSBjb21tZW50IGluIHYzLgoKPgo+IElzIGRpc2FibGluZyBNSU1FIHN1cHBvcnQgdGhl
IG9ubHkgdXNlIGNhc2Ugc28gZmFyPyBBIGRlZGljYXRlZCBvcHRpb24KPiB3b3VsZCBsZXQgcGFj
a2FnZXMgdGhhdCBuZWVkIGl0IGV4cHJlc3MgdGhhdCBkZXBlbmRlbmN5LiBIb3cgd291bGQgdGhl
eQo+IGRvIHRoYXQgd2l0aCBhIGZyZWUtZm9ybSBvdmVycmlkZT8KCk5vLCBtaW1ldHlwZSBpcyBv
bmx5IHRoZSBleGFtcGxlIHVzZWQgaW4gdGhlIGhlbHAgdGV4dC4gVGhlIGdvYWwgaXMgdG8KcmVk
dWNlIHRoZSBxdDZiYXNlIHNpemUgYnkgdHVybmluZyBvZmYgZmVhdHVyZXMgdGhhdCBubyBCdWls
ZHJvb3QKcGFja2FnZSByZXF1aXJlcywgd2l0aG91dCBtYXBwaW5nIGVhY2ggb2YgdGhlIFF0NiBm
ZWF0dXJlcyB0byBhCkNvbmZpZy5pbiBlbnRyeS4KCkEgZmVhdHVyZSBuZWVkZWQgYnkgYW5vdGhl
ciBwYWNrYWdlIHN0aWxsIGRlc2VydmVzIGEgZGVkaWNhdGVkIG9wdGlvbgp0aGF0IHRoZSBwYWNr
YWdlIGNhbiBzZWxlY3QsIGFzIGRvbmUgdG9kYXkuIFRoZSBmcmVlLWZvcm0gb3B0aW9uIGRvZXMK
bm90IHJlcGxhY2UgdGhhdCwgYW5kIGl0IGhhcyB0aGUgc2FtZSBsaW1pdCBhcwpCUjJfUEFDS0FH
RV9RVDVCQVNFX0NVU1RPTV9DT05GX09QVFMuCgpUaGFua3MgYW5kIHJlZ2FyZHMsCkRhcmlvCgo+
Cj4gQmVzdCByZWdhcmRzCj4gR2l1bGlvCgoKCi0tIApEYXJpbyBCaW5hY2NoaQpTZW5pb3IgRW1i
ZWRkZWQgU29mdHdhcmUgRW5naW5lZXIKTS4gKzM5IDMyOCAwNjI1MjQ2CmRhcmlvLmJpbmFjY2hp
QGFtYXJ1bGFzb2x1dGlvbnMuY29tCuKAleKAleKAleKAleKAleKAleKAleKAleKAleKAleKAleKA
leKAleKAleKAlQpBbWFydWxhIFNvbHV0aW9ucyBTUkwKIFZpYSBGZWxpY2UgQ2F2YWxsb3R0aSAy
NUQsIDQxMDEyIENhcnBpLCBNTywgSVQKaW5mb0BhbWFydWxhc29sdXRpb25zLmNvbQp3d3cuYW1h
cnVsYXNvbHV0aW9ucy5jb20KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpo
dHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
