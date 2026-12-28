Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F009606A68B
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IFg7wY4s
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 693F28063F;
	Mon, 28 Dec 2026 09:30:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T3njpWfk-GNI; Mon, 28 Dec 2026 09:30:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AB57A80ABD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798450257;
	b=sIgJsDvnBd0BtKs9xBpVaDXDj8SqBXmjAooY7jadRhfopKITU2JVh/wbk8Ui4+a5mY0m
	 3NJrI3zZ7PngqCte+g65AM8bBi/7s57DpElRyzgMUcnmc3G5aX5kOoiu3xEwHlUuUG7bc
	 00Efghqsd1SOZ82OKEtJ1ZfYc2lFsAxE4GZLVtBvmN/pn2K5YgYS2HBV7andx/KSgftpw
	 gNe6U88yjHWhvXUnVqXj3o38XHnfrzEI8k6tvouibYkZmBZ75ADNkwYSCf1F0PZwigT/s
	 0W/yBAGUw/IwX5+ryJUdYz95obT2RcXAkbX/8TaKcbdUW5cZIZfMKBsaB6sQbinFc8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798450257;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=5nRISRMy7mEBkHBjSFv+5lLTzltbnW6bty2g2hc64qM=;
	b=lLQJQ8THFIpIkd4M0Fx+osft/s3mqUwA+GZdbzsOzKyx0fYYzKS1BVSU/yJuei56Nz6x
	 EmRtxO8/RDKjIhHf8KcFGqJEPHSR/566/lL2fdIEs3TfFmhArds0ZCAamAFhCSz4hRw6d
	 odbYQzCG7pREbqNN1ztrkksBirGz9WcewN7lU8a8OhK7EB9ZueaRxkLMXjXoR0xL/G37k
	 68eztr1CSmR7cqIwKJLqnqnTb2eVov7q7W5kVSN8cMYGMUldpN6TFIDgQ+ajoIudQDdHl
	 /ToNyVCcFC/z2Y2aqs+pegItQKrMnJIXQREupf0xDDTTC7NpmgYyaLSd4N1aNMAnahA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798450257;
	bh=5nRISRMy7mEBkHBjSFv+5lLTzltbnW6bty2g2hc64qM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=IFg7wY4sC9YiRWH9yTj5JoGVw5WNNaVnhXTsSpL3Xus4tDK/Zn/k0NUSWtpTie1EY
	 cZUHcT4md+FI6QCn/k5u2WQxb5uxtKafItMcx6gAjioJYJvAJ3na2ughx5EHLSrDwM
	 DcqShqgFknCX+TQrQAHRf1A5sgHLdyzi2uARvpiVzjJRj+MstWbwGdzeM+xorlJPD5
	 0F7NftxSL6SjvZiTmO7Ty6j2/ebcdvh0iKBqUGKWKWx9G4Qp66DrDL6Z5eSvZVNnpi
	 kc509PlD5NeyuGxLEkTlbQxf2m2y68kKRonSW94B94OrkjeFW/3fEJHAJ9+poMsH2U
	 t9eTiUU3onMgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB57A80ABD;
	Mon, 28 Dec 2026 09:30:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AC1202A8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:30:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9275E405C0
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:30:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XRdpqfMGkiB5 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:30:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 221D14052D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 221D14052D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:30:54 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 478011A1C76
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:30:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 15B1260776;
 Mon, 28 Dec 2026 09:30:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8C51411550051; Mon, 28 Dec 2026 10:30:51 +0100 (CET)
Date: Mon, 28 Dec 2026 10:30:50 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Norbert Lange <nolange79@gmail.com>
Message-ID: <azIsR38fF0iCW24F@windsurf>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
 <20261225153608.1475408-8-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225153608.1475408-8-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 08/10] package/dbus-broker: fix build with
 musl and GCC >= 14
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 04:36:02PM +0100, Giulio Benetti wrote:
> The socket tests added in version 34 pass struct sockaddr_un pointers to
> functions expecting struct sockaddr pointers. With musl, GCC 14 and
> later reject these calls.
> 
> Backport the upstream fix along with the preceding change to the same
> test. Newer kernels can return a stale pidfd instead of an error when
> the peer has already been reaped.
> 
> Fixes:
> https://autobuild.buildroot.org/results/125d5a6a9fedd4222970f9dd0533a443d844373e
> 
> Fixes: 2297dfc0e79d ("package/dbus-broker: bump to version 36")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
