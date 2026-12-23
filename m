Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64982606A337
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UQN0jvde;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YmP/tpNF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2CB206070D;
	Wed, 23 Dec 2026 08:56:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ktOYnQQ8H8ad; Wed, 23 Dec 2026 08:56:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5ED44608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016160;
	b=E1Tolo1QPa+AQt6EB8myHG+skFKFz8dKJHTf2VhMj0YjBYASOn3fVdfIWhExJvfnmdci
	 ebmsyFkY/xiNJPx9xmTHp7J55ckc7AmiaIT/J8snaO7mCf4R5Wq+IDctlKzngJIJPKXRO
	 SlWlgbQyORIHmZerY3U018udOP2u9IfYQ6+nyfMBrxuMEZa6Uo8GQL6t+CVJSPEMpkCwQ
	 fqEBlKV/bbyZ4T5XxdmErH1D0u1HvzSKQvgvPb/UAMpL9B6ybtaWYpDMZpPcyRVD3s37S
	 bf1t6DfrIOSELFVrhU7XNkprrSYltqMG76aqOFFZ1HosuFz/dkayoIx0UG5yEoUG/QQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016160;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZO/MwmzxTlutyibmUGlbLQyRSD9E6URWjiQVj9Zr7g8=;
	b=Rl1YsTkkhtixnL3+XQxnHI7wo7+qqrCjoUdRHo/RSPCT7z3TikSDjS0g60GgKr9ItbrC
	 rvWQafpL57XyjtNoKOHHNVQOUJBTfhXMWk6jNMCJBpbFe4bbhVdJ2sn/MjAhc9PsZ1rbT
	 hKTUMIOe55ST0TEKmO0pHCpe1GZqCZGNzxl1ZYL4+QrH3v5MEBfIs+b7c/VnX1l6fr8He
	 9QapC1r9zghgZhh4L3ZMsr4URXFBFVZc16VpRDSbwywJq+DRw8tZ31W3XPrw+Dvdnbnso
	 aa4EOrcgfe7HiCl7JRXpQHo7IoEMW/Ti7VF3dBOGNyQk62N+qmQqI/fppXg18svZutQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016160;
	bh=ZO/MwmzxTlutyibmUGlbLQyRSD9E6URWjiQVj9Zr7g8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UQN0jvdeUnI2a22Q97lVpO0mv2+aF8ot/96UVETqVNq8rn4kw3X9MsXQ217LcYfX3
	 sFu/OgcFcs6w4I4Bp5Wmac7e14kNtTsmQ5Y0uO2d43R2Au3ns//B+5zXhkUkIV4XmP
	 iTrtYEvx3KZRbGAZ6uz51TwjXVeWu9EdhShfZyMm8ISaXWGle+W7+FSyhifTnFxIrh
	 Lt/Fr3ZLlUYF+lTxUJNwMlUPaqOKcI//voR6jGDd3zthqy5q+oeH55D0OaIMGDX1Bf
	 n3OHn36CfAPVo1XGTc/Vc7hHnDda+cuTpD1fCWPc0KtO/Jx09ZEBgDlmV6X15kD9U0
	 6CPsHeLyQcMPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5ED44608D2;
	Wed, 23 Dec 2026 08:56:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E52B02F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CB39980E7C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OUCmi7Op6LOy for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:55:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0319F80A84
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=YmP/tpNF
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0319F80A84
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:55 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI8Xx4X3C6VShgI8Xxh8QB; Wed, 23 Dec 2026 09:55:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016153; bh=AcnbTrWC6j0Xy5X802GOU1pYukBWNTJoDjIG/1nin0w=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=YmP/tpNFbSpLp0oRqIuWt1tXBFhOLDqDMUWNm7BtBp8bKNt4rp2n4GUtDIpfJJVe7
 RgyDNL58lCymJ2bir+FuIYshFEI1Gd6+JG2CA9FU2Ge2Y6mlzUTAqM0z4J39KN9FPy
 rNr+9gDjJd2gIWCEFDlAuGAWh4bu0x0dbAft6vhi6svXB4JEeimsmO4M4cNM4i/WmM
 Np9Nd1y+Qrs2HaZWf9HNXl8P9CXCaphpeJEUEiJDCWmZ7UB5sHgX1p4ekORsVuHXuq
 3jtqwGTvkEqiBWuCBNKavnWsi2BeBtDVSewqlSziqx//cwomwC2k7QPDZkyOi1/Ox8
 PdMu32YP5otfQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: mr.bossman075@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:55:53 +0100
Message-ID: <179801602261.3730859.3292642062077546712@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260604222026.1187569-1-Mr.Bossman075@gmail.com>
References: <20260604222026.1187569-1-Mr.Bossman075@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPBgqJP3VZULQxPaNybQunW8dtEYh77xcsoGMzFE6AXEhcs03bHZW4sJbrrDWOwXXIgkvVKdf6RUX71jFx56X5zBUgOWFMg0tY5kcmdOg9YMhMsmoG0z
 VHfHm1Mp15aio8I2OFFBf7uR/p0GlmhasgYYFy0cc9hjEVdncOWIK3CIPsmh5Qbjnvv4gz/tH5CRK9UT/8OHrRrIKCCjaYERj4WXwYIFH2m976OkyTAvwn+F
 /7oDu3oG1IxACWMQcLkJjS87uVvL5WbcxQpq7qm3TM0=
Subject: Re: [Buildroot] [PATCH] opensbi: Pass GCC_TARGET_ARCH to -march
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jesse,

> +ifneq ($(GCC_TARGET_ARCH),)
> +OPENSBI_MAKE_ENV += PLATFORM_RISCV_ISA="$(GCC_TARGET_ARCH)"
> +endif

I built the OpenSBI 1.8.1 platform-independent library with the Bootlin
riscv64 glibc toolchain, first with the default ISA and then with
BR2_RISCV_ISA_EXTRA="zba". The second build passed
rv64imafd_zicsr_zifencei_zba to OpenSBI and readelf -A showed zba1p0 in
libsbi.a.

> -march option in gcc when building opensbu. This allows opensbi to be

Small typo in the commit log, "opensbu" should be "OpenSBI".

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
