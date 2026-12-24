Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A721606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Qr5Uo8Td
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F21A40D61;
	Thu, 24 Dec 2026 10:58:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oEGiapHHyrAy; Thu, 24 Dec 2026 10:58:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3C82B40CAA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109900;
	b=Zmjfb6KvS+S8Zz35zB9k6xHleXxNbr6/O7TBA8bAVTKacWxV2LVyKt8bJi60S9YM+h+M
	 tVvwjP8D9vfkjC1wqYhJQEKvbMdC7WmapOwhA4e0Xx1NW8Xuv0XBVQhuPGpJYz4nL9Qwd
	 r5kmDeBrMuAIS7BCSeWtyve9ia83KlAg4Atoem0y46mCm9sXu9Mjme5uV/NbQ+zsNeu8J
	 cBKv9BLwT3oK/UYbEj/El4sNawlDnIGlcu+XgDaRIcxCahmkFhv9qrg+D9bqhSlSZc9ub
	 DqQrG8zfw1T5GR0hd08TdPk67f1VU2KVkWkYyhORBzqRyoxNhebwAi47ZCO86ayZlSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109900;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=6Yb6fFXE4+WSs3j/vSdas+QJ2K3BT9RQtlGw4w28IUE=;
	b=c4Atu+z96rvFG+1fOD6au/VS0QUV3kQZSz5bztnES4Zn6xM0Rmj4pjURI69iJp3gXe23
	 zicQbTY1gQvenYGvaT7hVC0WhAcIvNjOjSKdGs76Z9yPI5xl0otEHDbi/pSD1pcK3ljl+
	 0POSKmJrtkSbu/SGDBb5VYyLDnDpesEZHNRTbk/FQFmHmREvn0dQFPx20FajoUvtqSQ25
	 Q3o7W8mfEcy+4xgmMFi7BbrTcpqhDPuLgAXiUcInI0gprv8lQ4dmyAuYB1P8nSmvrULG+
	 RwMFV0+TSsOn5T34HCj9P7dh5RKD4wKf8euPNdoItF/FRG819ZDw7XxjcyAOX58Bwcw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109900;
	bh=6Yb6fFXE4+WSs3j/vSdas+QJ2K3BT9RQtlGw4w28IUE=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Qr5Uo8TdVaCpYq9SiF9NYlsXfG7KhmSjv3me6zkq3fvk7L64OcLf4xpaIJEDXTRfM
	 xPO8U5u5WO2rPCO13DFoqDJbyr/awXgLT4EMm4rn8HUEgJQFbFOpocwhh20AuLY4r2
	 DIhXkBmAp9IIdbW4YLnXmwrRMPkN2vKPTWf2GBBs5ofiAL0DtX6MMTSwLfpP2OY4mF
	 T5UCZogKDh82IG9HrtDKsG+xzr94DJR6RfMrrGYp0hNwfTLdkpgxaZehXkERwSJ595
	 wqpkSVxBafizDCp74RLg2M45kD1/dP5a34NGfvcNazn7uxPA3voZxs3jRCJl97PM1o
	 01dOqxZgM7PpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3C82B40CAA;
	Thu, 24 Dec 2026 10:58:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E85B2D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CD5AB4008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r_PVGFo4CWir for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 4D5B34008B
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4D5B34008B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:13 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b5e1so1637069f8f.2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109892; x=1798714692;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HURbed7uVM/Wb+TwvF6Gj+IEE/KdsPiRleR8cmQoVa4=;
 b=IsBj+492pMiI1IkoBg48rXJfiGZOvdbW6/T+AUl3W2xz5k4SfrF9oCa3kI2EfoiFlR
 ATO6UgOPWIIIoDD8cwZDRhBjt7h3VcFw9iLRksYiBy+bZhkaUi3Jh9MZh/qC+TzoNWy8
 3l2sSijWTcwTsGfJa9rnGA5hKq4vxqxRwfkI2ymIhopR5OHoy6BmAuUD3mxDOdW72eJG
 X8zYh9kEj3vDjr1MdDgxOSEzDzflkfB7YcOp9e4n+HHwTjwQEkRSFtmwIyDzYlaxUjeG
 tWm9ihoiLwG2nd88Fg57ty8qaHWrCHh1HtA7AezYTBgmg4IMUnonWDn9v15aGd535QjE
 FtRA==
X-Gm-Message-State: AB4q+uGn3KoqH0oVm1j4yK6tczLrPFeyt0XP3KN0DT7Kanx4f2lyEs34
 5hQvzniK6HIovg6BtLleOUd0u+1id32MDW/DU2l9QVhGWZwFdAY54AlCQ+v5aJqKfJ1Ix4MsuZO
 hfoSbWqg=
X-Gm-Gg: AZFdTZfu7zJpJ+3FBEpcVV0G+DeZgiSBnE+GbTc3PMmP0iyegZVPp3NneOF9F+DeP/o
 c9gU/rD+0xJp4Bpsd+bufOBY5g9eiSQMw3VioFMlJFaxRrKxJodVdY5H0kN5yrGd5tfkZiBCf1z
 J5B3VzDVu8thc/ruFucN39UqhDgP2UtkDaAJKJkFErXAJ8CmjHU/JNDbZFFyWMcU6vpMkjIMrFk
 UurojRCxz5RKyiw/xZz7k62uf8+ME2OzdgFGqGyjN0f7Vy4+IShDPxgVZP0qflD7YKPUPsIHAuv
 Vwe/8W71rywHEu9ZiB/NMWXx+NsIoVAAzJ7UDtQa217ASf03c5tBrYumblu6Gj9vHn8eD2rqu8Y
 mOxfVxjkmK7JBFyqa32xddBPcWnz+sqcnmuU2DdadoqJEPW/XEs8tx2TuSLyUSRq1fyheMPdu7F
 NGvqj1JZINtxK86Mtyr+aYtjSwWZt/82Zv87DEXrmW5SguNZS1RqiiXEel6Y/y750qmezZEp/zo
 JZMARMO2wpDhXMKV4ldRNUum6V0/NU6oryp6LoBEeTveNa+N2Pebuvcw/O5nXFZr2zKkO6gjMPC
 aRpnx6CzIzyKdZ30zxokQ1Qw9223eKYUazVOFWOt4lvbNSeI0SJcOTBaDPee7Bzb8tAyS+DJWQ=
 =
X-Received: by 2002:a05:6000:1a8b:b0:4f1:3dd5:c475 with SMTP id
 ffacd0b85a97d-4f13dd5c5fbmr9934498f8f.46.1798109892087; 
 Thu, 24 Dec 2026 02:58:12 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efc12e8f12sm28699423f8f.37.2026.12.24.02.58.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:11 -0800 (PST)
To: buildroot@buildroot.org,
	Yegor Yefremov <yegorslists@googlemail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:09 +0100
Message-ID: <20261224105811.687899-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209205515.3025811-1-yegorslists@googlemail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/libffi: fix linking with glibc <
 2.34
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Since libffi 3.8.3, closures.c calls pthread_atfork(). Before glibc
> 2.34, this function is only provided by libpthread_nonshared.a, which
> is pulled in by -lpthread. libffi isn't linked with it, so libffi.so
> ends up with an undefined reference, and every program linking
> against it fails, e.g. libglib2:
> 
>   [...]/sysroot/usr/lib64/libffi.so.8: undefined reference to `pthread_atfork'
>   collect2: error: ld returned 1 exit status
> 
> Add a patch, submitted upstream, that searches for pthread_atfork()
> in configure and adds -lpthread when libc doesn't provide it.
> LIBFFI_AUTORECONF is already set.
> 
> This issue has been present since commit 07c0bc3755d7 ("package/libffi:
> security bump version to 3.8.3"), which brought in the upstream
> pthread_atfork() change. It only affects master, but should be
> backported along with that commit.
> 
> Fixes: 07c0bc3755d7468380262401c2602ab65579355b ("package/libffi: security bump version to 3.8.3")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to 2025.02.x, 2026.11.x. Thanks

> ---
>  ...ith-lpthread-when-needed-for-pthread.patch | 41 +++++++++++++++++++
>  1 file changed, 41 insertions(+)
>  create mode 100644 package/libffi/0002-configure-link-with-lpthread-when-needed-for-pthread.patch
> 
> diff --git a/package/libffi/0002-configure-link-with-lpthread-when-needed-for-pthread.patch b/package/libffi/0002-configure-link-with-lpthread-when-needed-for-pthread.patch
> new file mode 100644
> index 0000000000..0f04843593
> --- /dev/null
> +++ b/package/libffi/0002-configure-link-with-lpthread-when-needed-for-pthread.patch
> @@ -0,0 +1,41 @@
> +From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
> +From: Yegor Yefremov <yegorslists@googlemail.com>
> +Date: Wed, 9 Dec 2026 19:16:55 +0100
> +Subject: [PATCH] configure: link with -lpthread when needed for
> + pthread_atfork()
> +
> +Since aa9acfb6 ("closures: give a forked child a private copy of the
> +dual-mapped heap"), closures.c calls pthread_atfork(). Before glibc
> +2.34, it is only provided by libpthread_nonshared.a, which comes with
> +-lpthread. libffi isn't linked with it, so libffi.so has an undefined
> +reference, and programs linking against it fail:
> +
> +  libffi.so.8: undefined reference to `pthread_atfork'
> +
> +Search for pthread_atfork() and add -lpthread if libc doesn't have
> +it. With glibc 2.34 and later, musl and uClibc-ng nothing changes.
> +
> +Upstream: https://github.com/libffi/libffi/pull/1204
> +Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
> +Assisted-by: Claude:claude-opus-5-5
> +---
> + configure.ac | 3 +++
> + 1 file changed, 3 insertions(+)
> +
> +diff --git a/configure.ac b/configure.ac
> +index 5a2a16a4..9ed2d35a 100644
> +--- a/configure.ac
> ++++ b/configure.ac
> +@@ -86,6 +86,9 @@ AM_MAINTAINER_MODE
> + AC_CHECK_HEADERS(sys/memfd.h)
> + AC_CHECK_FUNCS([memfd_create mkostemp])
> + 
> ++dnl Before glibc 2.34, pthread_atfork() is only available with -lpthread.
> ++AC_SEARCH_LIBS([pthread_atfork], [pthread])
> ++
> + dnl The -no-testsuite modules omit the test subdir.
> + AM_CONDITIONAL(TESTSUBDIR, test -d $srcdir/testsuite)
> + 
> +-- 
> +2.34.1
> +
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
