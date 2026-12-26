Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF9D606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VbjIQtdV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=luyzpZMt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AB6DA6067E;
	Sat, 26 Dec 2026 20:06:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NnJ2B9wWlyrP; Sat, 26 Dec 2026 20:06:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 25B0760624
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315589;
	b=ZhyvOBkwImEZPiPhlUF6eGEPhpt5rbIjTT0tzcSHWwEgDjAKtZZngrWeOA8umPmzODsp
	 NRJBVQEC2mpbWlfDwzdgeJs8WqrZwcRaQ7SbxenzWuiG9MIAy4q6uc9hFkKAcyUeLDSlv
	 v93GuuVG2TPTqYnxtCkNbgsM4q0I2e435JWbkaSKFN1m+XO4YB+fJSbVlKqdckdTpnuSB
	 bDQtzvXIwPc+77lw7ESY8H7Qex+aRcwFsthqvBuITqPGGTVOnbEHaOob2VgpJDsHTBBr8
	 sGr7ZwiOKoT3kgtquelaOZofN/QF0MxGT/Tso2CojK+02BnJrdBBQA58tHrz7QtHPBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315589;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=oxTqgWWi4JovAGzRcA3Uv2SpAxt1ETh8pkAyicaLCW4=;
	b=M585g/lGs/nXhRUx4/iN9/CWRL5hhi+lqsJSjcBI8+f4Lus/syCcv0yVblaKtrXZARn7
	 K8TX3zL93Wn8fWHqywiDtfEO62TtgWg87hwX0S2cJRhvBWNWx5Q86uYsNp5e/sHAHSC2q
	 p98Su2pJKAinzAPis/jQbc+aWkfQUujw3b1tXghZ1izYJfdNp+W5BcWJhEzgluN+vqpJ0
	 2ApPErghJwEPR9l+lKo8kTig7pDjK9PsDQnU8IOiEZcN9XajxIeEWJ4rqH/UgEr2UVaeF
	 AvpCrk0DKadIlgMYCuJvYjVqnB6h4DBm/fz1xzlsadRGy5mpBoe39SYCV1vqEaZMnkw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315589;
	bh=oxTqgWWi4JovAGzRcA3Uv2SpAxt1ETh8pkAyicaLCW4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VbjIQtdVnb817XCRowNreAzMJxVLng5u+aFMFp4yEJVU3YWLtYcPXj5Z3LIFzfwTc
	 95K0oOAW1hmO2ptAUd7ojB3PnuLINlkr+r7fKlBWcDkw31AziDNrZT1sPBXZBDnA14
	 lQeV0PguwfNBL6R68b0CyknS3tZs4pxNQZNQ+K9jn3XaHWyKdH66VfLpR3G4T8hj3w
	 AQuLR5RHuEm5Vegx0k1k7WukuoPPBUbNYkvmhy3ULyQ8cTSKBzs6XKIi3TfJyHQCrU
	 PqT/hS5VX8hrWDi73vcjk+5iCA3Td/+ZBn7xxOR3ieEYXMRz35srqlJlXJXK7MkNLu
	 CgNdswSnMc+dg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 25B0760624;
	Sat, 26 Dec 2026 20:06:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DBE7043
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C26964059E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6KcHpaWKv9Kl for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:06:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3F2254059C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=luyzpZMt
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3F2254059C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:22 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY1zx9uwJct6mhY20xJEpO; Sat, 26 Dec 2026 21:06:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315580; bh=hoIuY9VaeHh4larz9JTa+C0PsYbJC6to9+PvOVdK5u4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=luyzpZMtgnbIivCJu8wcvTPRorPLvNxo3hrJmd+dbIQGeIg/8c2T0izbZoBBd/dsS
 /DOD20uekEvsxxLAGtYEtwZyYgmI745UGi+g2BxIzywFR2kM9dojL3u8Z9MUlpeCYt
 2mSiOmEYDu4ImUYmYjghdU2YMGJL95g8cvgr/gevQYd29tHJJ41B+yrl93mY/8q6Lw
 uFoU6DZBxArGsthYK23JT43SCxiGqT9Om7t1zo2bF2J2p1LaihmOl4Rl7vpw36loed
 48MdDfPRJmkKqY9Ipo1Yjf+/7vLSw4PDSmsEyPymQM0ZfuUnK3kyQfuLefluF3QOxp
 eonZXOOyw33Mw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261107163414.560896-12-angelo.compagnucci@gmail.com>
References: <20230903163509.614740-1-ricardo.martincoski@gmail.com>
 <20261107163414.560896-1-angelo.compagnucci@gmail.com>
 <20261107163414.560896-12-angelo.compagnucci@gmail.com>
Message-ID: <179831558072.1338684.12516848352999980204@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:06:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCet6kyk3l3BkOvPqzfR+DZ9aF3JGWyXu8mEjk9mShhQQbeTsQR+0gxM07+omqhDXytPZQ1lo5bR0WJI+08xVBQTKDA7Q5z4iKwY5VQ42Ag7cEQ6jsvD
 LKKpbMbonsbZUP7oLvROHfPgsPzdhtDGXlUqzJlmAHtcwa2oMYPWMwM6bRMHlND1p5sNl38Xq2auPk4V6CGInq2OlQzTAUJIV4fP393o1H54GAyTsUC/F4Mf
 Lo/Z5wUQRPoVXGjvNkVwwiFIWQjsD+TlsowB1fKhJiYrToeLIgs15He2OjqhslYN
Subject: Re: [Buildroot] [PATCH v4 11/15] package/nxp-mwifiex: drop the
 unused make options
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

> -NXP_MWIFIEX_MAKE_OPTS = KERNELDIR=$(LINUX_DIR)

I compared the module build and install commands. Neither passes
KERNELDIR, since the kernel module infrastructure uses
NXP_MWIFIEX_MODULE_MAKE_OPTS.

The driver still uses -I$(KERNELDIR)/include/linux in its Makefile. That
already expands to -I/include/linux when KERNELDIR is unset,
independently of this cleanup.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
