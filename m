Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380C6606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 17:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jIm9aBD9;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IP3sYjfm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0CF1681FB6;
	Thu, 10 Dec 2026 17:31:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m4UGpy2UobJA; Thu, 10 Dec 2026 17:31:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9120E81FB8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796923897;
	b=V0R64I+fC+6aPwvX3jdA1PHBtDNHhSQpFHjUcLzOa+2Dh1S1/crbpS7uF49iZ+gEU/JO
	 4O1Gm8yi27XsLtHUUedyVKJJhZ245L3lHtfT7nABEOrBQCwheZ/1Fvb8QBbSEKelpOCsI
	 4Avv5rLO0VbRtdnEo3EzYh/dPu3MYtCOSnidcpMyLSnYIhs/hzuFoF1YPmoAKtlh+DEYo
	 +W/4FAOjPVY+rP4IobuS5UuxfTZcRIkb2y5aSsg5dLZXnlAwDjLTltMIsiUefJ6TRHDJw
	 FBPFBZPHADutt4TsOrtEowyLnLfPNjI6EjU7rU8eUsDwHNZKOVJDhsVl3zun2R2UqIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796923897;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=OvjgdQdZgYTHC9GsvAjDy8BAjRRaDnH4kK+eqoI8u/8=;
	b=QcsgJCkWSYUVZKiBEMGeWMnQZKmXr/wpEFyZFVJ+WMkE+bgshTqBQDvNP12/NuTS9EKP
	 HQ8SpvulUjUMisZ4uBK6f5SUg2p4X65UCkNz8nklS+unf7ZCVrCL01HWnRX31uuZ72QS5
	 bHf49WZJW/WKZmuD6xMSa1p1P/sbi7WJn25gJcxn2bGm80UvOfVR127VgXK7sjf6xKPxN
	 2joS6akoIl2F/W/i/rn+Uhe+8Cn6lSYP0KsytFf7puNeNG2FZEZROrZvWd50nz/Q2vyLo
	 C0fo8ZlcEhFyRP7qP1PU+sUgJydXcOuktJ/kgwSw2b29XX0fvtW9+YTnobyabJDq7Pw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796923897;
	bh=OvjgdQdZgYTHC9GsvAjDy8BAjRRaDnH4kK+eqoI8u/8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jIm9aBD9nXPmqIrlcUfoI608p8EBllceoKO346fWt0akgsMT515ceJtrk/pwy6fwP
	 yVRNwujKSrS2K5PCcfZiWQAKOM4AZNfImlfzBhhcUetrfnvdkV2TnIviH0rWL6WQGq
	 YwVXWtPV/SKrSv03Vu6Fl2XlzGgdwGcix4Cxd4j+fs3dDj0U30l2SvvEGLatFIgViG
	 eiUqDwvtiYEL81JgIgkeT2VP1qSEjy6PhqQp6jmvHpyfowqxTn0FY0HvsmS4tA54mi
	 GOcocS8aGu9mSjzdMJ2yX1m7HI0HlAi/Gh+1FfwlziMra+mI/lwQvKkeOPwfiQ+58c
	 mtx4g/oXjhQVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9120E81FB8;
	Thu, 10 Dec 2026 17:31:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 546EA372
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:31:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5162860B13
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:31:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k_lea-XqhANp for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 17:31:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DE36860B11
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=IP3sYjfm
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DE36860B11
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:31:32 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bhzMxfLpo6VShbhzMxYZQN; Thu, 10 Dec 2026 18:31:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796923888; bh=2MR0Io8u2T4h9AdahGK6FCc7MjVu4kos5Mh4gsEMRlE=;
 h=From:To:Subject:Date:MIME-Version;
 b=IP3sYjfmJfqAyF+JZYvuGsxZULimzbr3URGb7QEINEUzQVR9AP2giDXACZtkaOzr9
 nSnQmXlq1+qtTLJpMZmH2TcpRUg7o97Q2jJ0iId4/xeG3WnP13rbSXObz6vxwic/Ps
 Hk1ZYIKBDBX/7aAcDUrBnd+L3dVllw1/6bty7yG/l6lqp9oQw+yQsr9h0MmEAmdHvJ
 ZrxE5076g+D/PZj32cjg2FamBPrgpFfAVwufF6+GBXZ+Xr8Ei87Pe240uNug0A3c9c
 tly9tXSqAKujNmEQCUaGjHGu6OoHdAW1WBFavhyyndXULjgnBWb43ua4Z+js/iDLXi
 g/87qCMyVuANQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Charlie Jenkins <charlie@rivosinc.com>
Cc: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 18:31:28 +0100
Message-ID: <20261210173128.3968985-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250527-fix_support_lib-v1-1-18610605348c@rivosinc.com>
References: <20250527-fix_support_lib-v1-1-18610605348c@rivosinc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIqAXCiOu/JBso4mIvad2UgYzpLKKZJd2kkia0q8ZgAACtP74e2L4bua4juKKh0El43g0a9pAinLZC/jukts4yDBajsXI2Xwbjl6OaE7Pjs75fxXTku/
 tP5v/elXdE9Qe1eB4zrZsQoG9ywc8H0Oli4PRS4d2YGlAoVnW+zX/zUx0qtovEbjSr6J6JLrpOYCIo76sTW66l1tVajYgva81kVKibkNIgyNM8PKEmvdDkRU
 +GzygaknS2p05U4zdSI3l46Od39FRuhB30dpEbBt/YM=
Subject: Re: [Buildroot] [PATCH] toolchain-external-custom: Fix support lib
 dir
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Charlie,

On 27/05/25, Charlie Jenkins wrote:
> +		echo "LIBGCC_SO_LOCATION_RESULT: $${LIBGCC_SO_LOCATION}" ; \
[...]
> +			echo "SUPPORT_LIB_DIR: $${SUPPORT_LIB_DIR}" ; \

These debug echos should be dropped.

> -	if test `find $${ARCH_SYSROOT_DIR} -name 'libstdc++.a' | wc -l` -eq 0 ; then \
> -		LIBSTDCPP_A_LOCATION=$$(LANG=C $(TOOLCHAIN_EXTERNAL_CC) $(TOOLCHAIN_EXTERNAL_CFLAGS) -print-file-name=libstdc++.a) ; \
> +	if test `find $${ARCH_LIB_DIR} -name 'libgcc_s.so' | wc -l` -eq 0 ; then \
> +		LIBGCC_SO_LOCATION=$$(LANG=C $(TOOLCHAIN_EXTERNAL_CC) $(TOOLCHAIN_EXTERNAL_CFLAGS) -print-file-name=libgcc_s.so) ; \

This path is shared by all external toolchains (Bootlin, ARM, Linaro,
custom...), not only the custom one, so the subject should be
"toolchain/toolchain-external: ...". It also changes two things at
once:

1. the test now runs on ARCH_LIB_DIR instead of the whole
   ARCH_SYSROOT_DIR, so SUPPORT_LIB_DIR is set much more often;
2. it looks for libgcc_s.so instead of libstdc++.a.

For 2: libgcc_s.so is a linker script on many toolchains, and it does
not exist at all for static-only toolchains (BR2_STATIC_LIBS). There
-print-file-name just echoes "libgcc_s.so" back, so it falls through
silently, but it should be thought through.

For 1: the original comment above SUPPORT_LIB_DIR explains it is meant
for toolchains that keep libstdc++ *outside* the sysroot (Linaro/ARM).
Taking libraries from a second directory for toolchains where they are
already in the sysroot could change what ends up in staging/target.
This needs testing at least with the toolchains covered by
support/testing/tests/toolchain, plus a crosstool-ng one. Could you say
which you tested?

Also, you mention this depends on your v3 "toolchain-external: Fix
external toolchains when BR2_ROOTFS_MERGED_USR", which is still pending
and no longer applies to master (toolchain/helpers.mk changed with
merged-bin support in 28694dcec7). Sending both as a series, rebased on
master, would make them easier to review together.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
