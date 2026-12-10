Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F9E606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 12:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SIelM8Yb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwN6KnNJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 21D9881F67;
	Thu, 10 Dec 2026 12:41:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uEc6vFsia26h; Thu, 10 Dec 2026 12:41:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4510D81F6A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796906494;
	b=Y55vJuNBhXGYTPSDKRVJ0pE+2klaA8sG4a6eLwY6Lyuhp4f8tpls8ffMpbA6rfNuLLNh
	 KQhOf9ddC3q3Z5m0fyZWUEi3OdQIkz0fNyUVnZJJWLLh3NRb8bxUn8apTHTsLlKyHwZzv
	 ZZKo2mxO9rt9RZdteJ2zC+Oa7IIbo/uJKkPjnrDM/6ppaKNIZG6e92a+eR+Lh8foSeCEC
	 dxi1y+486rmlxW/Fxx0Ap98wc/c3BckfMyOQUMVOnTZVndcMuiZUftXqhUr0HVa4LQwPK
	 4gCobZ6nngQfSoQwBgEBTO1H5XisD2cTRQd9+NPubnMEqqFN1uWJZ3bFFWrTn5Exf/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796906494;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Y6RydTXBSguls0/YriLFyvbnSY/KOjy18gExJpzQ4Rw=;
	b=rGLu9syRq1sYp7+eDruK7ey+EHSABLGTt4zE1YAhM6Gphi+twUBHoTjvPMi1rrGSb2xQ
	 ogIs0G2s6/hn8A0VVnTKjsP4oZ0qVtQDByaFW3bPBF79PkJv0cCSGeTdhckYX7IDLdyeN
	 rGFv4Kc0CMzW9OF5xNdw68vr/IgsLnOfH7d8odvxXwh5Y5t0Xttokf5TdmecqiOYHra2s
	 CgMPUA9oMLEd/LWlwkb8Pr2qcO60OeD26SDApO7Jh8bwSWFYyHmqLRnaht1Wpe6zjXPDZ
	 ThgDrBEZjsxeumVtdKlwfAKldnoBIJYXHqkvvbHcSsYdcFnNcB6gsZkuW85gt4jdbOg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796906494;
	bh=Y6RydTXBSguls0/YriLFyvbnSY/KOjy18gExJpzQ4Rw=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SIelM8YbJ1TgvQuXmfMSHRyDpK1ko+p52vAevYXisO+oxKWzAzBIHv3fQxHjdyuvD
	 yAnlLySo0r+sJciWWOc+WUSvU3/+7ZPL3U4eMqj7vDymq7DSkhqXF1sU8sMmlrd1zE
	 t+jPJU6B+A87xQF018xlZRDElXsc8Jo8YTMPuce79mMx+yumnNQzdPkjAfYiIKlaBD
	 jrXs1RRdIcxDK64xdaSDBJyaMbZw/krstoEDkO1McVcZopaaDhMAKlgKlO1cmVyTKH
	 VYRi+ZioZbjz5sbW+NuMu7t/sY7OQCAUcox5vMt3Hz50oFLJy8ZCg61xuetwBuU4Vi
	 t8vlWrXM2SI/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4510D81F6A;
	Thu, 10 Dec 2026 12:41:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 079A176E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 12:41:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ED99640BA4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 12:41:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i2irXFU5PnJx for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 12:41:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C8C4340BA0
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::134"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::134; helo=mail-lf1-x134.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=nwN6KnNJ
Received: from mail-lf1-x134.google.com (mail-lf1-x134.google.com
 [IPv6:2a00:1450:4864:20::134])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C8C4340BA0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 12:41:31 +0000 (UTC)
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-5be4b61fd3dso2182815e87.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 04:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796906489; x=1797511289; darn=buildroot.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JRPaZmO1IwS2+ZN21vGfMvFfOrTTBwd0U48Tn5nTtDY=;
 b=nwN6KnNJZ1niPK4gcqL1eS6E0Syxa351sO43GqQHeyLbepajJp6c+rocERWEtkaJRP
 DOvlZ7aWokY62Un1FO4TYrQCAcgmIrEeH+oVtR/wSBnePy1ptSL9E21sXuzndhbhdnRQ
 YvYSajxiha6HiYD94ZRNvyPZcAUgJv6YTsNTJGVBl4pE0Tg4y5cRTEFwjS31gSM9uMFJ
 ilsGvIrymmVvCgBYzuDbnrkK4p9gUugZp/CERgPw9ipZ4KdnJdRI9p3s6Q4tYdZ4++RJ
 YJmTprnAFurlsKtJMWwkEisvq6CZHXX7H5gnzloXr/YOYbIe/jtjFIUZHQnQJwVZ3NDB
 GwgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906489; x=1797511289;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JRPaZmO1IwS2+ZN21vGfMvFfOrTTBwd0U48Tn5nTtDY=;
 b=Z29FlzXSpB8Y83r1fnI7rF627buxo5ksFgG8iFuahKGm/YHtSAce1ENYvuI7Zoya4C
 1uOrPiO3BBQWOqvkTwVDT6EKiS1Vyi/OTu8SkN+AS3okm51CQjCtqZVn/qa0VrmAFmwJ
 e1iE9uxDmTaM4QbGB4ARBS/yqTprHflI0FcFMkzWTH2WvusdXi7v7h5mnMovYUn5XcdO
 1jzXfCLw/3t07YZVFzWnZPfSgrf28poGtIvy5/AbNBNT6adWvqzj520JE1+2aI3LZSK+
 R4D7qDNixtvaOdliPkD4bERagYGHZzy/mhuyWabN1ooMueK3QnyHwdUSZPmhtBIyjuS7
 gEEg==
X-Gm-Message-State: AB4q+uE4g7hY3KGxr4QVurh5SFWueEH72plA8tUZuW9DQc5Wr3UJmyB6
 cCL7Ksr/uPYMYd7C0TAq5maQMcps41C+PmSxrs/w4lvTZklxYVfvHKSbk7OiAsNkMn1PTF2nKd6
 dzvz3cj4MhZsSlDc9xwuAUnLT/PzXe4U=
X-Gm-Gg: AZFdTZc0n6bqiCnsabAOphIs5i7qA5/gOwa5ioLQ/ozXWGW/mw13yt6o3gFV/EoydXr
 6wESxddT7ICO7L7mtdmwakkQxyexM6zFtxs6IrpTKCTJ5jWg+uoEtlDkuoyzCsMKq+iqfdvXL+L
 rdt+HnWLNUlgeCyxX0/SCgxwoSZ1WlPrEKssmmwiVsxXfbGGPPWVi1R1BoZFVunkIKc3X+gp990
 Hpwx8PB3v1ikqlcQi4v1Hq3LX4xOFhZ02zRe1LPQ9tz6ofQFssNeW+9MZ3w7WzlaJpNa5uMuOcV
 YOMhBApakqtjMiNZsKqjG6QDMtKcZsTIaKXMxlVKkwRRIfDvtxR963o8cLchhjyEMNoS3/THaEj
 hoU4b5fl+47hVPSLNnMpeBUC7B2SzJLW19Jxd9AeaArLtNufQ0yoArOZlOc0QHhQbDa/AFJT72t
 Zr3YCnOM5r2OpoNjRj60YbqnMe+QYEwrNSLxImZ3VS2Q4vSOE=
X-Received: by 2002:ac2:4f03:0:b0:5c3:a326:5e80 with SMTP id
 2adb3069b0e04-5c3b4a6d298mr1498412e87.4.1796906489021; Thu, 10 Dec 2026
 04:41:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
 <CAOMZO5CCnMK5=7_zxh4QX4ZRocpBkVM5gOqMUzdeMS64msZabQ@mail.gmail.com>
 <CA+TH9V=YS7P4gSGouE8c0ZC0Q6YK9KcijWH7oYL_UKHFj=hk3Q@mail.gmail.com>
 <CAOMZO5ABou0qf+ZheZQCEfQsiMwHOu16kMMOkRAOXSEWvcjPww@mail.gmail.com>
 <20261210111609.1446470-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261210111609.1446470-1-angelo.compagnucci@gmail.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 10 Dec 2026 09:41:17 -0300
X-Gm-Features: Aa3M54otmFL7xmDl1caH-pKSqZGwBtTvuoCteHlB5ToCPO-5er_9bbcstGRwemY
Message-ID: <CAOMZO5BCpxQCeFr-nMDsDhnXY=jnEQvgUc8wkQ4f3s2k5z5Bbg@mail.gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Jean-Paul Etienne <fractalclone@gmail.com>, 
 Kilian Zinnecker <kilian.zinnecker@mail.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [Buildroot] [PATCH 0/4] Luckfox Pico Mini A and B: new
 defconfigs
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
X-Spam-Status: No, score=-0.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW5nZWxvLAoKT24gVGh1LCBEZWMgMTAsIDIwMjYgYXQgODoxNuKAr0FNIEFuZ2VsbyBDb21w
YWdudWNjaQo8YW5nZWxvLmNvbXBhZ251Y2NpQGdtYWlsLmNvbT4gd3JvdGU6Cgo+IEkgc2VudCBp
dCB0b2RheSBhcyBhbiBSRkMgdjQsIHJlYmFzZWQgb24gbWFpbjoKPgo+IGh0dHBzOi8vcGF0Y2h3
b3JrLm96bGFicy5vcmcvcHJvamVjdC91Ym9vdC9jb3Zlci9jb3Zlci4xNzk2OTAwOTUxLmdpdC5h
bmdlbG8uY29tcGFnbnVjY2lAZ21haWwuY29tLwo+Cj4gSXQgaGFzIFNpbW9uJ3MgUlYxMTA2L1JW
MTEwMyBwYXRjaGVzLCB5b3VyIHR3byBTUEkgTkFORCBwYXRjaGVzIHRoYXQKPiB0aGUgUGljbyBN
aW5pIEIgbmVlZHMgdG8gYm9vdCBmcm9tIHRoZSBTUEkgTkFORCwgYW5kIHRoZSBQaWNvIE1pbmkg
QS4KPiBJIGxlZnQgb3V0IHRoZSBSVjExMDNCIGFuZCBPbWVnYTQgcGF0Y2hlcy4gSXQgc3RheXMg
YW4gUkZDIHVudGlsIHRoZQo+IFJWMTEwNiBkZXZpY2V0cmVlcyBhcmUgbWVyZ2VkIGluIExpbnV4
LgoKVGhhbmtzLCBhcHByZWNpYXRlZCBpdC4KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRy
b290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWls
ZHJvb3QK
