Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99A3606A682
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=obaItpav
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AA67780A9A;
	Mon, 28 Dec 2026 09:09:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DOsdN8WlU1SL; Mon, 28 Dec 2026 09:09:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E546880A7B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798448997;
	b=rmdvFJ+/dRd925fhCE0nHYFVRZimUXkahgWgrHv9ZuFrtKmGVv9RwtTMDsrhOImmmiHV
	 KOMqtsgWDto4zxncJiSx0xE+9NIqG+S8YEDe/pE7eW+efBgqcXOWBeQmF3RuxSBTf3StM
	 ruS6TIgjFAH4cscVa2Jgzwld0J/SdieM1ecdjQEOQQ6HXsh/q+7jr8ARKdpay90vuiD1s
	 JR9urZtYbOPbv/FK2o0xZ7XLrcQ1jVbPhFMct5m1YFwklciMf1gURXc6cDh27kOoRBivN
	 V5BzuH9R7INAUeVPIfZhsNojB816mR7oBrbcFnxR0l/Q14sNMVx28vq03FcsEtmjoVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798448997;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=642kF23Zydahcq3dzftpXKA8NtM/qhlVbJMJeb792DQ=;
	b=QmirFlybtxO6Urjgua9YND/9vjIZvpPAlxYsh7cfMh9UWtOLgawtP7oDDE0nwATJDt9M
	 2igm/fltqjOdFEIGSzD5c5LUpDb+CzlpSW5Z2/VGDhWNhYYEljsjtDxWjMJ4PNqGWrZI9
	 N8eHpqMQeKKruR19dGiGtl2BtcgC0XYo52memrAwDC2hX3NkZKDS3w8btfb6wUY1o3K3p
	 H8sUiPdOYR6y6+Jmvel3hwPboCD6Le+xnWHiPRmzBfefXMpEcxms+5p9OBgnP/l1Qw7gN
	 ZDQipU6SAVv8r9lhks5fVGJcBx+qvCiHO1DyFyN5PljE3UMlyYFp2apaOqaZKCZVxlA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798448997;
	bh=642kF23Zydahcq3dzftpXKA8NtM/qhlVbJMJeb792DQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=obaItpavgouTwSZNhb+paAWXVHILH6WAmwtMXXAHQCv9VNK/6NjLaxeyM5nNex/Bh
	 SRtB9PtAedDRymwS6MPFQNSUfjmznF5tPimFGR2nOwzJaGDr2LS4mjFOdqnlVdesa0
	 QkzNyy3apH6ngz8hsLbYljZSapRoT5d+L7JbdqI26wpl8ZASUlDgp8O8RiovLhBwcr
	 qvgB9zxkQ2RjrM/zDtvK7Z074/LRdb5WjjWrH6gaGrpEkIER6kINKJ/7Mb+l0lOoMv
	 sr7KcG1htikCB0lnyTGww9LA6jFA2iiE95VWnGWlk6p0g9IvKbbsUa2pMsS9XUrEdO
	 rdUAcgxTQnXNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E546880A7B;
	Mon, 28 Dec 2026 09:09:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C120D1
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:09:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4DBDE405E8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:09:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xJhUW-zbsANu for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:09:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7D4314052F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7D4314052F
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:09:55 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id B27CC1A1C76
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:09:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8247560776;
 Mon, 28 Dec 2026 09:09:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A2B4F1155006C; Mon, 28 Dec 2026 10:09:52 +0100 (CET)
Date: Mon, 28 Dec 2026 10:09:51 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azInJGJkjKf_lBR_@windsurf>
References: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
 <c326e179924acbb22ae3573e82ea4beb79db57fd.1798135259.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <c326e179924acbb22ae3573e82ea4beb79db57fd.1798135259.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 03/11] package/pistache: fix build with musl
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 07:00:51PM +0100, Giulio Benetti wrote:
> +-#if defined(__linux__) || (defined(__GNUC__) && (!defined(__MINGW32__)) && \
> ++#if (defined(__linux__) && defined(__GLIBC__)) || \
> ++    (!defined(__linux__) && defined(__GNUC__) && (!defined(__MINGW32__)) && \
> +       (!defined(__clang__)) && (!defined(__NetBSD__)) && (!defined(__APPLE__)))

The project uses meson I believe, so it really makes no sense to use
this soup of definition tests. Instead, a meson.build test will
replace this, and it will be both simpler and more reliable.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
