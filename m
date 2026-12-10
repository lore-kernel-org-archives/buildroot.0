Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09123606A330
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 16:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Vu6TQzIY;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nleYSJ7m
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CF2DE40C38;
	Thu, 10 Dec 2026 16:06:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SlJmdHchdlup; Thu, 10 Dec 2026 16:06:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F2E7940C10
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796918777;
	b=V1e/zArUXsnoIgnxyXy2F0rLgeUMCiihhnsRxekJ+v40DidVYns/K8PO1W5xrOveUUvJ
	 ErU6irQvgZis4tZD25tR1m2F2hOCOYJjduolWER1Yww//fZ2FWmLYu5bXVTwJ6DlbRUEE
	 QwkJXTV2UNV2TSw00RBO7tC4AK53/acqROPs0KFBhBwbUNV3Xy1id7gg+iLpquMaTlcLW
	 /97zkYsLJGEWJbZmj3/KbN7K+jX96Jjp2zJodXGNXQrWNwYpT506JMG51/vq4SfUqtoQJ
	 imNyERij2hbSSm8d48gNRZcdsKi81g/IN4m29ElsSQ0LvbnG4ReUA93YGXF1FkdRj6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796918777;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=MkedHHuF+9EOj7U8HtME0zy7DUbNbSQnocC0iTMJAho=;
	b=E+haGglEFyTyn44rlkwvuTFrOzEOg/u3tT/FXsL19QusJHxOpmb+8+fGgZelZqSXxhuF
	 xr+EYfHnxW+QCeb0IWPJdv8RODpc0Edv4ujxqxLWSYuNQaXjOG0quefN5Q1nzDz43fg4T
	 AFcPlkcP5yR7wpgCE1KLd3RpuLdyQ/zVnff4TnITuJPYBj8o9urg1knBbiqEzomkpkSuL
	 kVV6AywOgykP5IB2Xauevm29viaoPy+dOf7ZuHOeTC7ctXzMnF3jCmUBI4B8QAQLtKTR9
	 bwfbwaJJga9UjqHsLMIPaApQwn3BjbNjfQBb6rKGEtvrZ2Lw7m3dgmQ56kQK2fvy3eg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nleYSJ7m;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796918777;
	bh=MkedHHuF+9EOj7U8HtME0zy7DUbNbSQnocC0iTMJAho=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Vu6TQzIYb2Ju0m4M7Ed5XW+8wMcUiN4h6obm+kPlE5dLQj/9rC94emK9OAAfDOT1U
	 8V4s77AcFk+QInUeoXnmXxSjRa4rKRLpGvZdgPjVwmb0A/OFESev1y+Htb4QsFiAe/
	 oEwD7kWcYFPGffMXSL5yHgvIds4YPnJmedn50smlNY2ZUK1bcmF66Ir1/eyuwKMGwF
	 LW/3TWgW8KR7nbXKwxKfCNgKeJw3XV1RzDdlvcmUjcoCjtoaq4UsSdJqN9rPSyOl+q
	 pPEk5hmstMqlz8oLOJr58zxLXFP7Inho+yXdEblnUDnKWaAwsG4pmVYZmxSO1W553/
	 5Inxj6yxx+i0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F2E7940C10;
	Thu, 10 Dec 2026 16:06:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F3E4325
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:06:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0107340C10
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:06:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nK0LRDFmLq4I for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 16:06:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0286D40B3E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=nleYSJ7m
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0286D40B3E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:06:12 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bgeoxeKrh6VShbgeoxY2RX; Thu, 10 Dec 2026 17:06:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796918770; bh=SiwYsf2l8ODAE400YYg7epFi3KfH/mbm2Ac3rYsd1J8=;
 h=From:To:Subject:Date:MIME-Version;
 b=nleYSJ7mO1QH2M4any7IQbXdqiZotFZzQpE3dkPXitBS7/C0rgL8Tol+2bBaLRxsg
 N2l3jlIp2QxR2BxU2a3JUHiDEdEB+9IxyhLv4cWgbRfdM8mfxAwDt8if828HYgECK6
 SI5aqPrRmaYTzwl0QydDrqOjge9mbqN8KTfk8ZlXjVCWcx46FWbeoJUIdXvLpl/Nla
 JTAVIg3QAi38jJA+8Oo+cUQ+4HySc6j0xKYWJiCA+8I249cNVKNyrtAn2xIRbxyCx7
 bOSoTsB561xmp8xbw4uNEawylJlsKZzPsYkWRozuf5c8Fldp/WWLeyoaBQLLHF4C8r
 e1YxxnLSo2Htw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org,
	Charlie Jenkins <charlie@rivosinc.com>
Date: Thu, 10 Dec 2026 17:06:10 +0100
Message-ID: <20261210160610.1419429-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260307114256.325624-1-bernd@kuhls.net>
References: <20260307114256.325624-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBibiFsqHZyJUDON064g6lZ+nqcXMFfymFKDYzdh34sNktLWq4VDw3UywPwMkhMZSo0HoS/E+TbFpPZHJhRAaeni5MrkRhMvvr5nBfq4NuULtm/H7uy5
 XL2IuTmFKNG+X50WVYDVWL0xW95RVkR8zuHKMf62VpefBxA6nsSMGtuJ7kypGzpD6gBwulBMVx52IhONg2Yc6YthEWGH9VrDlRiaukE568Aw4PwzMK+ny+nB
 WdZ81BEoJwkrBqJx2VxB0tHI22kn9kyBgPDgVjCrI/UyYkBmJjtJdNt1q/mJgjYz
Subject: Re: [Buildroot] [PATCH 1/1] package/pixman: Don't require vector
 when BR2_RISCV_ISA_RVV
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bernd, Charlie,

On 07/03/26, Bernd Kuhls wrote:
> -ifeq ($(BR2_RISCV_ISA_RVV),y)
> -PIXMAN_CONF_OPTS += -Drvv=enabled
> -else
> +ifneq ($(BR2_RISCV_ISA_RVV),y)
>  PIXMAN_CONF_OPTS += -Drvv=disabled
>  endif

I've build-tested this on current master (pixman 0.46.4), riscv64 with
RVV and the Bootlin lp64d glibc bleeding-edge toolchain (gcc 16,
headers 6.12):

- master: fails with "RISC-V Vector Support unavailable, but required",
  as in the autobuilder report
- with your patch: builds

But the root cause is not old kernel headers. The autobuilder failure
you link had gcc 14.3 and headers 6.18, and my build has headers 6.12:
both are new enough. The pixman 0.46.4 meson check itself is broken. It
calls sys_riscv_hwprobe(), which no libc provides, so the test program
never compiles:

  testfile.c:17:27: error: implicit declaration of function
  'sys_riscv_hwprobe'; did you mean 'SYS_riscv_hwprobe'?

So -Drvv=enabled fails on every toolchain, and with your patch RVV is
silently never built, even on toolchains that support it.

Upstream fixed this in [1] ("RISCV-V: Use syscall() directly"), which is
not in a release yet. With [1] backported to 0.46.4 I get:

- "RISC-V Vector Intrinsic Support compiles: YES", and the RVV code gets
  built, both with master's -Drvv=enabled and with your patch

Your change is still useful with [1], because toolchains with headers
older than 6.5 can't pass the check. So could you send a v2 that adds
[1] as package/pixman/0001-RISCV-V-Use-syscall-directly.patch (with an
Upstream: tag) on top of this change? With that:

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

[1] https://gitlab.freedesktop.org/pixman/pixman/-/commit/8ad51d4555b6a14901f09cb537a98db3c60ffcbb

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
