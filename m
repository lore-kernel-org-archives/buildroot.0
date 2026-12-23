Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B1A606A31F
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 18:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OWlp+/zo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csXKZsRt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 186ED810A6;
	Wed, 23 Dec 2026 18:44:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oVVOrPBufVkw; Wed, 23 Dec 2026 18:44:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 31B09810AA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798051475;
	b=aVAyY19nWOs3mfvzb3D8qhdTObRTAgk985IVhowZqb+cq7rqcgDd0dgbFozdL22VWfIn
	 YmFzjZXevz7yV7g15mdVbY6+/JfgoXlVzY+BX4mRM7l5/VH2heCrS+b0+myMrG3Z2b1Xg
	 ahJ4B+xfuRzBHXjBuFQ7R49bZ18v9GJGb0Q56oJ29np4uclbnrOsscrdTaBJdpgCUtnKI
	 SfqFgHB2Q0T0OfCtj1n6K0wXu6qRbXLwFdgivBy74tkaJNG92jw+iFt/SFfRXtTApqCxA
	 5GtMm6h8fW/zMm2R1XgDse6Tygg2QFLIl1uadyqKIMxLmUNhoIuyaH1dp8Vv6grjkyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798051475;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Errors-To:Sender;
	bh=Q9+TAHGexjpT+HH2eC/+c9elboJteD8klccYlcGSRY8=;
	b=FhKr1Dw3UiD/PJtdjJcNzGTB2STbcwVDXCvb6HE0vcIerv7Cy8gyYwLVoH5u5R1yiBRt
	 DhQu92mK+kZ9rYI8J7sGE/nqmFyGpvNSEvECxM0gBOjraJr5Px8braFYCiWjp7YN9+iCq
	 EhcBdoaGPObQ0J+SQsSFE98h2ei6Ki0eh6UwT8+GcGXpsFuyu/NEn//7MtgkbklxnRA8+
	 697qpNlJhhqIzcWtMxXXQ8wmtSDe9zHmjTvCsHJTr8l9lhHdPbuWUOJGs9vtBdq18nbAU
	 PmtPYvv50QR2eXzrFX+87jItcRhaY230nauNsmvLVSK3llchZUNnJI4davV4Ts5aghg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798051475;
	bh=Q9+TAHGexjpT+HH2eC/+c9elboJteD8klccYlcGSRY8=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OWlp+/zoNqbhV54S2sEUr9Xlnlyo3YGfwgsXm5q69Sa040M33l6c0HXrZkGCbc4ZW
	 F9YStLoCGXk2pn/LdADPATLt/6mstGokj1mNAKeEcAduyX7o630xHcFXEjTWdhdYFH
	 PdTfxA86rUIKaT0ERU2zALpDPXl+hNE2yDCzMyXgcSQTIZREbmRM12I8LzWMML2OhA
	 ooQ+YTKDbGsk5Tfh+jHLYdL9geGNL9UeFWVeFE68bcD/NhxQEe+b9VgXcfqQAg/5Ur
	 SmHNIYFvZTBYx2AiZOiciAeO4YOH6V0y9sZ8OT52IQw5XFl12RnG2xzk9N9w9CRUDC
	 8JG2w4VIRsmsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 31B09810AA;
	Wed, 23 Dec 2026 18:44:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E5C8330
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:44:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 851D560B02
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:44:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9h2VdNoLF4tg for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 18:44:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BB5BC60AE4
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::530"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::530; helo=mail-pg1-x530.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=csXKZsRt
Received: from mail-pg1-x530.google.com (mail-pg1-x530.google.com
 [IPv6:2607:f8b0:4864:20::530])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BB5BC60AE4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:44:32 +0000 (UTC)
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-ce15b24ec2fso850575a12.3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798051472; x=1798656272; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=NiSwvWDJPsBArFdPvIwxGBYD4sclQqlJvVJ3uS17bO0=;
 b=csXKZsRtjOxZikKj07jSiK78BCNG6d0No0yAjfeHv+mqxTSabYriO71Knxb+xq0/Hs
 utByv3du86JtlX2x3nJMnMBVzV2uYXPd0zfOASADLiolD4/m5SG0GkqweA1qpgVIQCNj
 DmiSPJAT0ZSt8z0rWqFGt0NBTNcX2EToHRE5jOcNigCgl/y3cjYxwzYA8+BCO+sd6fix
 hTSJLeQShQN4TI7j4Cm2wNolxSDst0vK27jAa7NOQDa0oquSmGn79eD5m52dqZkBPGFv
 iDxtLabIAV2JQOYkHeqVAseFWTXyT+ZhGQVMaKq5eSlfYZODe8ifMGHOg2vyvR5uiS1/
 wHNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798051472; x=1798656272;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=NiSwvWDJPsBArFdPvIwxGBYD4sclQqlJvVJ3uS17bO0=;
 b=EXmlyAXhvq4EOm2egIP3wy7cxOeHYYvbWDjd378YDm+bVQgHSE3TNiehw/rLhVP1/D
 EBU9y6rceTwN/QSjT+DqTmv+2g0sBWE8P1wKd7s1sqOPB4MAwgJYdFdr7kxpAotHCEVv
 nWPzBcPLxUSIdyuwiv/CLVQFVDIsar6adTDBUFiZnXtz71bo4klDuzSQSzXbf18VMvhX
 pSG9AZLMsz0t5CGjCuKBXnJtIhtdDP5IkFuymo+kB3x+rB1N7a1TdOIiW4lMTxm42pVo
 ifmG2P8hN/Of9bfMn5Sak6uBzt8ITarWRlxy4r24K3QlWV2i8K3HHFk/2ji2xwQDmI4P
 LFWw==
X-Gm-Message-State: AB4q+uHW5xxIFfhsSCMvOh0TIzLuEUkpV2zLYCTmVt9CfiTsQXzKTZKn
 b4KfYYhepZnDTcSSTN17QC8Kjpv17dIQladnGqhmT7Nmoh70QLMBTh1rY6BsBwU0ke88uCKe0eA
 hlLIIwWuSNBQSvJ6KR00kKf5H8scnkTc3Hyez
X-Gm-Gg: AZFdTZfs80o63tzeee8jOm4qqS7YqE9caKqZurpZeQxwWlJI82fX6vyAA7Q4+wdxikE
 TpmHnDL0Usmu38RDhSHY9qa1CATpRQ/DwfDml6NqR3HUGni7DZlM6SgW0ujmiyQHp3y5p791ha0
 kySTDJElD52bwmxP+lvRb+lQlVbgItRW16T7fTpQKelfK2VisgLYjAcTtMuPSPW3pegZpXbDQdC
 dmwf44OBnilCwP+y+G6bF8E2shIOXZhFhbfD1hcfD3mFwjiBw0bh4Y/Xxs3CZa6ssrgkO6iBUzG
 pcR/70zqjOadBGICWBDwHGX38s9ihfk39lG/of63aRKHtYZDHwV3aZ12YhwpwIOcIGNgBjVuAVE
 cC5ck8qNmEl6PEZYkvJAyALYjuMqVw+yp0Y4wbtoe+0QPL7nMQ6jcZRHq1mxxDPOxWzNlyMuK2O
 IER4oroBDqLRcDdtvQpJ/tCcaAW/MLS05axM4=
X-Received: by 2002:a05:6a21:e081:b0:3f8:63f6:c8a0 with SMTP id
 adf61e73a8af0-430dd5183aamr6339939637.52.1798051471535; Wed, 23 Dec 2026
 10:44:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260428202308.2045378-1-chakrabortyshubham66@gmail.com>
 <20261223162135.3257026-1-chakrabortyshubham66@gmail.com>
 <aywLfYdpEyEuiyIw@windsurf>
In-Reply-To: <aywLfYdpEyEuiyIw@windsurf>
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Date: Thu, 24 Dec 2026 00:14:20 +0530
X-Gm-Features: Aa3M54ol9-pKD_SFCvWxvOuX3Tc32fa-KXI_BF0BJzGK_Y7wSwq49DOR9MW-uhc
Message-ID: <CABvxksxHAWEznyDGsHuy17Ua38qW_Ha+bJhARuDs5=4DSvjuiQ@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH v3] package/inotify-tools: bump to version
 4.25.9.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============8071113634169890675=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=1.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8071113634169890675==
Content-Type: multipart/alternative; boundary="0000000000003fb1fe0663517baa"

--0000000000003fb1fe0663517baa
Content-Type: text/plain; charset="UTF-8"

> Is this patch only needed to work with older uClibc versions (which
> ones) or also with the latest/current uClibc version?

Both, one part for each:

uClibc-ng <= 1.0.57 needs the "#elif !defined __ANDROID__" fallback,
as <sys/fanotify.h> lacks FAN_REPORT_DFID_NAME and
FAN_EVENT_INFO_TYPE_*. Example: br-arm-full-static (1.0.36). They
were added in 1.0.58 (commit c08beaadc9).

uClibc-ng >= 1.0.59, including the current 1.0.60, needs the
<linux/types.h> include under SYS_FANOTIFY_H_EXISTS_AND_WORKS.
Commit c172f40f65 ("sys/fanotify.h: drop include to fix c-sky
compilation") removed it from <sys/fanotify.h>. uClibc-ng defines
 __GLIBC__, so inotify-tools does not define __kernel_fsid_t itself,
and the build fails.

I tested with utils/test-pkg -p inotify-tools, which covers 1.0.36 and
1.0.59. For 1.0.60, I only checked the headers.

Regards,
Shubham

--0000000000003fb1fe0663517baa
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">&gt; Is this patch only needed to work with older uClibc v=
ersions (which<br>&gt; ones) or also with the latest/current uClibc version=
?<br><br>Both, one part for each:<br><br>uClibc-ng &lt;=3D 1.0.57 needs the=
 &quot;#elif !defined __ANDROID__&quot; fallback,<br>as &lt;sys/fanotify.h&=
gt; lacks FAN_REPORT_DFID_NAME and<div>FAN_EVENT_INFO_TYPE_*. Example: br-a=
rm-full-static (1.0.36). They<br>were added in 1.0.58 (commit c08beaadc9).<=
br><br>uClibc-ng &gt;=3D 1.0.59, including the current 1.0.60, needs the</d=
iv><div>&lt;linux/types.h&gt; include under SYS_FANOTIFY_H_EXISTS_AND_WORKS=
.<br>Commit c172f40f65 (&quot;sys/fanotify.h: drop include to fix c-sky</di=
v><div>compilation&quot;) removed it from &lt;sys/fanotify.h&gt;. uClibc-ng=
 defines<br>=C2=A0__GLIBC__, so inotify-tools does not define __kernel_fsid=
_t itself,<br>and the build fails.<br><br>I tested with utils/test-pkg -p i=
notify-tools, which covers 1.0.36 and<br>1.0.59. For 1.0.60, I only checked=
 the headers.<br><br>Regards,<br>Shubham<br><br></div></div>

--0000000000003fb1fe0663517baa--

--===============8071113634169890675==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============8071113634169890675==--
