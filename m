Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF9B4606A332
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F+8dXm/M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJ/9lTCA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6F715605EC;
	Mon, 21 Dec 2026 09:17:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yroj3hw5AaKw; Mon, 21 Dec 2026 09:17:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7DF9460622
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797844629;
	b=H/LC2dOhT1kXU0yu8f4CfPD9qmXjmQAzJcqHJ0I5TjO44Gu/UyuEAAIUR08TvfBTkuRF
	 HLzuY5irEZ6Jb2U9fkIgVSuoW6fRG0BdmNUvdwaGtetcbsXsSL1jekl8Hj2g9zjXMQ8zt
	 6YpVPuEvDAgz00MuW6dGVXoE4ILmgCjW3QbRGwNxYo2wLXtw8ObMjORNchRxE+JM0d6gv
	 Lta6LZFCiLRn6dTdwQODMDFZ24l1Rpq3/YPus5w+izjGmKdZo70TAabfwWQPY0ZbBQBrX
	 tXcsuO3xuCUMK4pPQHNULo2GGZ/zNx3pxE1eu8HZ6r9pwHXlQoaOlyM+YY5GeaV6y0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797844629;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Ls0ZS7Or43AYoa8LAiP/WClUGZhnGhjOEyVZB5fW9sg=;
	b=nZXmoI1v7BS88uDmmeoKh4u4dR+u07xUQ4dU121BlPkVF3CMnEgnBG05OcEsvp12YjyL
	 6tt/PWDMhXKvQOBlq3aeoHQgDH3fOmKym2AnTKx6eQjvdo5uen1hCVRMwcZfN/QdWhdvi
	 uNcfgiNmKlZckkjdsZY54mHAoMkEtEWNJVcn94jlKe3y0bH72TnnLvgucMxMRcFm927P5
	 Y0WKG3Mv57L8DsokHebXQvBUrEc1s5Z69uHlJ5nPXHeh9ARu5dBLSoCK0ZkHcRxN9sy/z
	 AZoHP/cPX/4TJ+WxTju/Co1EiFrSdA5pYp0XY8PZZbdsdQbHEnRYP2TnxVCBrAjPvOA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797844629;
	bh=Ls0ZS7Or43AYoa8LAiP/WClUGZhnGhjOEyVZB5fW9sg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F+8dXm/MayP3o6IFhOkQZuPPbx2TN+MetQSENCqQMzuOIx5Fab5mlPTImsaGSUreU
	 MEHoTryUurYIwrqMbcr5+kH/PYGPix9PPXS7RcJr1PLNF7EUx0wlHVEC+qCp2x58FT
	 P1pLjtIfzZvRkPkHr+N9NXeMBpcs6hNKwuc5xwcscPV4V97H+XAFdXFNS/4qbuiqrR
	 WwoAZ/XKU1TLl4gCOdvQ2YWCt+m7jFQFD6lsdLSL9Sv4ohbYdxs/F2CDxGcPK6bMUN
	 yiNTS5wT006aiWP8gq0XqvNshsM9RO89ypdDrPb7mYOCrDuuXZ8qRGamXIuQnnx/Th
	 MX/LzKa0mcg1A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7DF9460622;
	Mon, 21 Dec 2026 09:17:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 84262105
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 819D480CA2
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pYpmUrMqJydr for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 09:17:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7543180C9F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=NJ/9lTCA
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7543180C9F
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 09:17:04 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so31524375e9.2
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 01:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844623; x=1798449423; darn=busybox.net;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=qD+htXkHicY+0CjmeCLbF1W2ZASoU5BesYXb0dtiSwE=;
 b=NJ/9lTCAxeFS9XtC64nrDHcuGez1lIvOpD7Aggfxj4cB9ETR1i1kSmHVtLPLs9kJih
 oY2p+2qDCB2LxB855lFn29Kdx/wXKOYS7OppWi94iZw+jUdgnsaGNs1MDHtIPuZfHTYO
 3IVHmFVlSFJhtOdmzcKfbCJTHDel7lomN7iD8zN28EvuNBX3KzQrDB7+L6TWC3WDIk31
 gz0XiHhUTYrroOwbv8bSu0SghEoj853gYFRtO6DE0FzhyLzKRlDLYd9MGszPHB4ZVnqi
 Xgup53saRn9/RG6qiWBPQsLjhQG6hwwS0Ib13b3QHpOtZwrgRD8ih1H6774hXdW5Dh/I
 H8Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844623; x=1798449423;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qD+htXkHicY+0CjmeCLbF1W2ZASoU5BesYXb0dtiSwE=;
 b=hIqLcMOmG8MPup4/zvUzohWT3orESr8xQ7+V1xx/uQ++4GW8ZFA5BMhUTJOcyDI+U9
 aglsvzxOjKnkNGn8tBZ/SgX5xbcApMy1HbfFbOsVSzjPdLwTthOtcWW1z42faPgp5s8/
 MvYA3aCJ7U02/RC12sSuhEub8Vj1PCW2Gf0/k5Xm9X559vc1BKcdugThY4FI6P/PNHIh
 4R3rCe47gIovQu6Mf12W9/h2R+sQWHgCpYb8adpRM6uIKzgruK9BlCCYR2R1gWajfyzu
 sclkyKsSo1JkWBwZ02AhJHPvCc9wHSCkDQENIf0w0Hs+4JObe/tGNni0pG3zq7gLoykw
 CH5Q==
X-Gm-Message-State: AB4q+uGmZtATAObPKBDz4IhP54OdkKBYvZAvUNsCVg7/7qrzA/H5C9Bp
 dSvqsq+9eBSu441SNhFcgeUP45j+/sTC/5PfVYXx+3Uqt96ebYb/VVbFmjhLEw==
X-Gm-Gg: AZFdTZdAJ2li9TpKKB4gES9GitqATNEzxJjj9SZCRxHuYzUAhif5WKjirjzeId7ZXUk
 Tpby2cLQ3VzkrPbbtWb9fDapJ0KiWmetQdc6rskmY2EFcCuKTvd2rPw3pHDh3AfDUQYpq5e9B89
 K8Zqi4PX39q7VpaZxvvxj9Zbs6B1+o34VDNGN0HdR6BeFlSfLjOx6fYdwoI3923U1GtC5Z0QBoC
 9/LVl+ZfYbAHXJkEy2VDddtOMoM3BPYpbfCPZs4qxcbasnX7E7te1MQ0PTTlS2ps+hynUDxp93r
 DiZyOO3tp5daB/GGplBl0gciOD/u2oQecoinhKmb8snm/ljXUg19frVfqnS5ZUEDBkVAX9SCViX
 fK+QI9ZdDD0kiNvVFdewkNEg+/UtGw0owr+eP4oFtzk86rtAhNyaJ+zoxu57OpRPnr8vyMz9gvL
 Jig2AIECpX7HQ39ak/DcKlS3BMXoiD3d9eT7tXGVn5VYpTkOimptRZKAgPbEbfOxpr2Ow1QJpH5
 xhz2LZTJSqJdALu2dbbm/VBAxYM8p2Rz/ZmA+4LmzjSKniGEob52bu3LM2sadUHCBTR4w9uEr4u
 510iBQxC0Wf2BR91ypVNGW1vjLasILOtqzcFpaepw6HA3FQG6Cema20LtW/VUr00EHKNgNpShAu
 5Ew9uF7VewDAlt9G0V5uEiN3Jh3OK6Q==
X-Received: by 2002:a05:600d:6506:10b0:4bd:a1f2:6145 with SMTP id
 5b1f17b1804b1-4bdb253d2a6mr70233425e9.10.1797844623138; 
 Mon, 21 Dec 2026 01:17:03 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda84c0980sm98629875e9.1.2026.12.21.01.17.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:17:02 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon, 21 Dec 2026 10:16:49 +0100
Message-ID: <20261221091657.179589-2-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221091657.179589-1-francois.perrad.86@gmail.com>
References: <20261221091657.179589-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/8] package/qbe: bump to version 1.3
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ZGlmZiBMSUNFTlNFOgogICAgLcKpIDIwMTUtMjAyMyBRdWVudGluIENhcmJvbm5lYXV4IDxxdWVu
dGluQGM5eC5tZT4KICAgICvCqSAyMDE1LTIwMjYgUXVlbnRpbiBDYXJib25uZWF1eCA8cXVlbnRp
bkBjOXgubWU+CgpTaWduZWQtb2ZmLWJ5OiBGcmFuY29pcyBQZXJyYWQgPGZyYW5jb2lzLnBlcnJh
ZC44NkBnbWFpbC5jb20+Ci0tLQogcGFja2FnZS9xYmUvcWJlLmhhc2ggfCA0ICsrLS0KIHBhY2th
Z2UvcWJlL3FiZS5tayAgIHwgMiArLQogMiBmaWxlcyBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyks
IDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvcGFja2FnZS9xYmUvcWJlLmhhc2ggYi9wYWNr
YWdlL3FiZS9xYmUuaGFzaAppbmRleCAyMjUwYzQ5M2EuLmY5NjYyZGIwZiAxMDA2NDQKLS0tIGEv
cGFja2FnZS9xYmUvcWJlLmhhc2gKKysrIGIvcGFja2FnZS9xYmUvcWJlLmhhc2gKQEAgLTEsNSAr
MSw1IEBACiAjIEhhc2hlcyBmcm9tOiBodHRwczovL2M5eC5tZS9jb21waWxlL3JlbGVhc2VzLmh0
bWwKLXNoYTI1NiAgYTZkNTBlYjk1MjUyNWEyMzRiZjc2YmExNTE4NjFmNzNiN2EzODJhYzk1MmQ5
ODVmMmI5YWYxZGY1MzY4MjI1ZCAgcWJlLTEuMi50YXIueHoKK3NoYTI1NiAgZDU4NzkwNWQ2MjBk
YzVlMWQyYmZhN2MyY2M2NDJiOWI4MzdhYTg5YTMxODhjNmUzN2I1M2Q3NTZjZjY2ZTMyMCAgcWJl
LTEuMy50YXIueHoKIAogIyBMb2NhbGx5IGNvbXB1dGVkCi1zaGEyNTYgIDJiMDI2YTkwMzhiZTAw
YjExMDJkYTkyMjc3NWZmZWE0ODU3ZWE3NTVmNjM2OTRlZmMzNmRjYmNiZGViZjIzZDYgIExJQ0VO
U0UKK3NoYTI1NiAgYWRkN2YyNGU2ZDMxYWFiNDk1ZTk3NDFmMGMxMGVjZTk3ZmRhMjVhMzMwNDdj
NDIzYmZjZDdiMWRiMzMwNjUzYSAgTElDRU5TRQpkaWZmIC0tZ2l0IGEvcGFja2FnZS9xYmUvcWJl
Lm1rIGIvcGFja2FnZS9xYmUvcWJlLm1rCmluZGV4IDA0MzkxZDczOS4uMTJiMDFlMzcwIDEwMDY0
NAotLS0gYS9wYWNrYWdlL3FiZS9xYmUubWsKKysrIGIvcGFja2FnZS9xYmUvcWJlLm1rCkBAIC00
LDcgKzQsNyBAQAogIwogIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMKIAotUUJFX1ZFUlNJT04gPSAx
LjIKK1FCRV9WRVJTSU9OID0gMS4zCiBRQkVfU0lURSA9IGh0dHBzOi8vYzl4Lm1lL2NvbXBpbGUv
cmVsZWFzZQogUUJFX1NPVVJDRSA9IHFiZS0kKFFCRV9WRVJTSU9OKS50YXIueHoKIFFCRV9MSUNF
TlNFID0gTUlUCi0tIAoyLjQzLjAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5v
cmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290
Cg==
