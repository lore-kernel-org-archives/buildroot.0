Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88B9606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CpxONUBT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BrXstO4D
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F2FAF60B29;
	Wed, 23 Dec 2026 14:10:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vdO5Rt0dcjPK; Wed, 23 Dec 2026 14:10:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 17F3160B43
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035015;
	b=HAl8j9duScje3Dc21xMXb/lecj85+Q33CxBkt4lDVLetd+JGqy/nSeEmE/Gepb/mYCnq
	 ZgFy3OkpdixkCp6UMno37e9EuPUEz/DL9mO3bSdRZ33Cr4XBedW8io/a3axvPo1li+iCn
	 c9ed+yXU7iEBBhAhMIKHXHvpV0iAFMuX3CJ/LxqvaL4+YsDgXYG0+86t7PYG4C/d05es3
	 lmXjrYkiKNLBfzAT8CWwECuh7z7Ls/mITNNd0DxhlcWhQBZ7jCB5yeQshP6pnHEZsI7R/
	 pkqihvQ6+r8NvjXjxEwVJk7U6vdJyMfcEGTs6y5VZkKDQ4bzv6wWw0xPlHn5FfVKaoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035015;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=FwTJNdeQEb/1lYboQ25ni+wY33ZYT8hQhQOgUgym5/8=;
	b=pPpeQtQQDCu4oYjPwq/C7rbcvqQMovdvQsDEdbXSpYY4Cm8INn0wg3uI0TkkAxaujSej
	 O9rW98wV6q/gVqhWrUNT1tDOwcMv6PCNG3bo21Wi6VYWyUeu3aFMtePo9RVkQdF9G79q0
	 EYsK0ucv4bOwLXuWOaKFO5rkN83ERmcibBDkQ3YdiCMgldxZcmdy2SWf374bny0lek2VH
	 8W6PNXNRC3AK0xcP9rGzX2tcaXZHmZraP7DMfnkIXkNU4l+zJY+jJzmUFhPwhZ+nN6M/C
	 a2PvP/gmYmoABVvY+LVcVV4OiPXIXZACLt1smHs2jGmcHQbo5oEqKz0KGg3Ovx8gg+A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798035015;
	bh=FwTJNdeQEb/1lYboQ25ni+wY33ZYT8hQhQOgUgym5/8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CpxONUBTHBOqimdOLn/ZdJGHnKo4A57ETzLZTSkN7lbPN79xJM007bqKJ70KQYyxr
	 j2a8yKC/5XVAXI9EjUvo24k8ngt8eOwlLnHDhE5L5Ov2Kinhbll9ygOtWmS9rXOiW3
	 4utyAwCIxJIHnM7hlrRcBwnRlLrm7sfC69OoEqb14waEjOJhWPyE2+GpoWDqzlori6
	 JVh4UOG4lzxbmW/jXRJa7IhWwQUeW/OfP9t+gKr5jOSiidql4Zrcz9hXOf4iFRhhd2
	 jAtlaHE9zlf50K0bDNkwduIIEPhPXaJEfN7hcrqE6ATiozEYzCksYxuZIebmZthSqR
	 0TJ005tR2iBqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 17F3160B43;
	Wed, 23 Dec 2026 14:10:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F0D535E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 003C140A80
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 34Spv6pmxT28 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:10:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AD5AF405C9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=BrXstO4D
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AD5AF405C9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:06 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gN2axWjf8V5J9gN2axGk6o; Wed, 23 Dec 2026 15:10:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798035004; bh=xd1GaH25IB9VaxBUxhOSzkaJfRoi40NS2osQPrcYyT0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=BrXstO4D84SBB8SWjRBkPauy9CPmNpMCJL+ZpKcPvHBYyeVyIAlYiQynFUpiq9nPp
 /2SrHt/dYGZnB6hbzu2r8Tp6+zFC3g9HP7ydJ0suF99TcD1F+Rh3odt5bYIkd3u8QK
 VDp7qpE2tW1oN3eFsBOhTj+oc6pda/2Cso1/VP2L0QtoyxRZfM4HXa+/qp0GsODO7/
 4ZKjlQW5nOP2ErcBRu4eWWLHI8heBo4URN7FCo7qhSe5SKsKeGEj10T9SH7yExSY0R
 EVB0xdpHFIGzFGSfAuX1fdfSsmIfJ/frKwtusRsYS0SmGnG7U9kF8sFocp29rhrHSI
 +nmVLMTdJ6HlA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Joseph Kogut <joseph.kogut@gmail.com>
Cc: buildroot@buildroot.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Wed, 23 Dec 2026 15:10:04 +0100
Message-ID: <20261223141004.3535875-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260819-concurrent-test-pkg-v4-1-a84c1a54e90c@gmail.com>
References: <20260819-concurrent-test-pkg-v4-1-a84c1a54e90c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPzJDLEfcCDaDcDSkYfAGA4P23NcjdaNkdxdY6nlHayXR/LLcFbQnrDNSMAIF+8q2x50zlB/xGToPAByXyN2jniPuWqj89MYv4ZFkCPvVPGILD8lmORE
 lFJbA5WtAvWb7iHhosSRNeMODQoEMD1tvdTMHRIq5kxAIKsrRMuliRy30tKH0B6YGEgaJD9wjKsDluPbXP74iVfWN6AI3/5XCDXXo9RBjf5dkUIgagO5zXmE
 UhbOVG0cTeCfzdrlqTdFZUhObHrkA5ebEqPFtcbjaOwO3izQAACi24LJOhZIo2EtESVf9Gp3lnHX83yBVRj0UA==
Subject: Re: [Buildroot] [PATCH v4] utils/test-pkg: add --jobs option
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joseph,

> +        printf "warning: GNU parallel not available; running builds serially\n" >&2

I ran utils/test-pkg -j 2 --prepare-only -n 2 -p coremark in the
reference container. GNU parallel was absent, the warning was printed
and both toolchains reported OK.

> +                --ungroup build_one_status {} "${dir}" "${cfg}" "${pkg}" \
> +                "${prepare_only}" "${keep}" ::: "${toolchains[@]}" || true

Could you use grouped or line-buffered output here? The parent treats
each output line as a status record. With --ungroup, workers can
interleave their output. Each job only produces one short status line,
so grouping should be cheap. I only exercised the serial fallback.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
