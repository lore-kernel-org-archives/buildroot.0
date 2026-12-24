Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EFF606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 12:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XGFj0EUl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9D87260601;
	Thu, 24 Dec 2026 12:57:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qs9EdmuQDUo8; Thu, 24 Dec 2026 12:57:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org ACD9260678
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798117045;
	b=SsA/Xdtb8o+pGqYOO51zYq/ZALQZEyX/ktxtTtqw0HbLSzzoGTvL8zPBoA+RcuqQfkjo
	 4KpXui32Qz9Jg8/DMRzKwXblW87kwtDse2pMfTtipshmH8qRWk7QdTLRzbxt0Azj8pSyQ
	 SVKvGKtAK099i0O8Haa8nw4x43KdqE26adBCuK5d/wtNj5VYldGy19+TWKfqOkrXCut27
	 bxeRy2bqVMoCufsnFvXcOt66FN3meJvY3WigkK7G4w9za7eejWAsCI304jGsRpo1z5z1K
	 Xvss2hXxXbdFkPzs/i4Mg0NRfdLmi1WGIwLOqTrI0wnYWu/v1hiKOdgeVu6JDIVIsng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798117045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=euNWOwNO0bsKAS4zNPMQET981KyAkpC6g6u1KpPPLAM=;
	b=Ylpo4VcA5XI7ohDPo6yojIQaO0mO0hy3NxDb7crO5XrxfUfFAJ6ee9KoMneDtEGjLwhj
	 /SHhnAzNDTRInK4EPuds5sb2RMGJPreS+jnY7Zrcm0rYyYN4KRWnGgVfXYHOaJHObEAJA
	 ifDgsoGS+rV0cGgsZgeOjuTuypowednXFdunSbWNquAEFvkYsKD3rTCVSV4gwpNbFPBkp
	 NNBABIh0NfxI2Dt1GFyaZL+pVZjEYjoRcUFH3N1Cofl1kgZayHwEYLfTu1XiHFTLc9+7N
	 s59K+gwKMfI5mao5+3ByBKnn6AT5m6pL97s4HLEluII4HnCgpCI+U1J2wNcmUcZtnmQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798117045;
	bh=euNWOwNO0bsKAS4zNPMQET981KyAkpC6g6u1KpPPLAM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XGFj0EUlJqGJ4qduR8gAqAcbeTy6iNKyTJvJ9wnzMrqlFZEzPlVay1F/UYyJWG98O
	 GlkJOT5e7C0ialHOISFsbmJlYsPnGrmMxPz5843g6RYElqmRNtSuR/reH+ZLs/b9Ir
	 UUkrcp94UPuP0Wul5KgfCSd3tZjKIChr+MmqhZ02PKcgxnyIag0NWnLvPOK8MhQs+7
	 9OPDd1zt02MuUcUbyILlfmwrknCTw4wj2VFCNNkyhR2uljlgs6KcW1Y3AQKXR+mDwz
	 uwPkr0QTSbN2hpZXLC1D8ps+gwk9fsRKQcZhn38/UIjqO8qq1ngAF8GgHPgcHUC6cc
	 0O/bAh9+yunUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ACD9260678;
	Thu, 24 Dec 2026 12:57:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6005C3A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 12:57:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 51D4860601
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 12:57:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2NNeHLPxuVu8 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 12:57:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B63EC60678
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B63EC60678
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 12:57:21 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 941B31A1BE2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 12:57:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 69F48604ED;
 Thu, 24 Dec 2026 12:57:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 09E42103C13ED; Thu, 24 Dec 2026 13:57:17 +0100 (CET)
Date: Thu, 24 Dec 2026 13:57:16 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Julien Boibessot <julien.boibessot@armadeus.com>
Message-ID: <ay0WZzJL2fnD-Fif@windsurf>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
 <a6f89d736d5cc23efa43c50536502472fe95bb73.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <a6f89d736d5cc23efa43c50536502472fe95bb73.1798102464.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 03/10] package/libcddb: fix build with
 integer iconv_t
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 09:54:38AM +0100, Giulio Benetti wrote:

> diff --git a/package/libcddb/0002-lib-handle-integer-iconv_t.patch b/package/libcddb/0002-lib-handle-integer-iconv_t.patch
> new file mode 100644
> index 0000000000..eb7e1d097b
> --- /dev/null
> +++ b/package/libcddb/0002-lib-handle-integer-iconv_t.patch
> @@ -0,0 +1,46 @@
> +From: Giulio Benetti <giulio.benetti@benettiengineering.com>
> +Subject: [PATCH] lib: allow iconv_t to be an integer
> +
> +Some versions of uClibc-ng define iconv_t as long. Assigning NULL
> +to an iconv_t then converts a void pointer to an integer, which GCC
> +14 rejects.
> +
> +Use the integer constant 0 for an unused descriptor. This is also a
> +null pointer constant when iconv_t is a pointer.
> +
> +Upstream: Not submitted yet

Please submit it upstream. I know upstream is dead, so it's unlikely
to ever be merged, but if we start making exceptions, other
contributors will complain that we don't apply the same rules
regarding the upstreaming of patches.

The other option is to drop the package because upstream is
dead. However, I'm not aware of any other better maintained
alternative.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
