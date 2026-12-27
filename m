Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91551606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 18:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QMtcbEtV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 687E7605F8;
	Sun, 27 Dec 2026 18:21:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5s53hsDhvTfo; Sun, 27 Dec 2026 18:21:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 89FEE605F9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798395669;
	b=Sk4XIBlG5LxNVI+dvNCdvZy7H/B9349X1QhAe779EIgYpL2SdDj0cpoMWsx0hW83LDUM
	 bbj9RmrytlL9Crn2/OJT0oNX+uRVUYl8DJe4ZgLIgrz9EW/ymOMpQ5v7ot8DzRgGIb1sx
	 uyDVi9WIh1XyXE/WMGsKLcTHDb+7TFMTA1jCEKnj39J1ZfVcaD/q9RjI3WvQt8OcvwsHS
	 Krsb1e8VQ6kb75zq0/kJbAm8LLqskFYJ6U2j8RI+BuSkWF9+9lryk/MiUPeZO4rMxIN+n
	 xFe5t2l7AQ+iNs+kHILZNOIMWSiok2w4YCNqgcVhCkEmS9gOH6uWfBI1WB5xVzjBc/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798395669;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=1F8JYIAeCXlExhHM5nEYHD5ocjHNExbTguHHK97z8yI=;
	b=i55bPPUjrDflzYN4sQYaVKacxKVrROSJQ5ODh4cae4SOxhrbJH2lfuWj3McEURfPX6lv
	 wEsvD325wVkUwLAyCZgGA9tRBDSfmIhmnTwn6AvPFl3ykyBH/NhhQRg6aJwydlO3rsEE+
	 NI+AiZV3499TlMst2qyTPflo4vRqJVlJ/o4azlrUJ9q3Fso4I6FIkqesq4CbD4JBmnVnt
	 Wu4XU9ScBvU6it6I15ouuRLMnPgv6PUo+KeSz3fDIJoVchL7BMAdMenG+HrrUjq0B9nRz
	 uRGf0qyCv3kOVY46ivM+WdhYzR7kCy4aqSCHoDO6YZmRWz2Cqx25xSAAYK8DGEHRkMg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798395669;
	bh=1F8JYIAeCXlExhHM5nEYHD5ocjHNExbTguHHK97z8yI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=QMtcbEtVRMtEqJmcz2aoQ5Mrks8XoIpR/MQuGKwt0+MRsQer5B6nQHSFDAkd8ua99
	 ewi9R+3u5rsZ3KjodtLFzXcWt7RewdxdCgfBcDkj+4iHl8Qmgjr4PvS7aU6duhmNV/
	 yIwUZpEGOZBLMVwwzL5/NLaa9tDc10fElo+/aKe6T2BSd5x+jr5sZdoXjJsVF1AOZf
	 JjUhOMl4UQtJu1cOuDcmCg/7qTafNxVNBAAHMIoxnpPFpSD7JiyDx0Bej2s8lbuARe
	 000F0R1wv+dYUfm+pgWw9sIm2EKyZXOOqyyUD4Ft5p++VcSWg3E2fglXzeKhukeqvb
	 y6ADcdNdenozw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89FEE605F9;
	Sun, 27 Dec 2026 18:21:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 67CA1A66
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:21:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5919C4009B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:21:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gdu-03T2Fce6 for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 18:21:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 524124007B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 524124007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:21:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 5296C1A1C61;
 Sun, 27 Dec 2026 18:21:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 112D2604C9;
 Sun, 27 Dec 2026 18:21:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5BB0911550051; Sun, 27 Dec 2026 19:21:02 +0100 (CET)
Date: Sun, 27 Dec 2026 19:21:01 +0100
To: Fiona Klute <fiona.klute@gmx.de>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>
Message-ID: <azFXCNqbyyONHS5E@windsurf>
References: <20261215135247.1198535-1-fiona.klute@gmx.de>
 <20261215135247.1198535-2-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215135247.1198535-2-fiona.klute@gmx.de>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/3] Makefile: sort lines in sdk-relocs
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 02:52:45PM +0100, Fiona Klute via buildroot wrote:
> The order in which "grep -r" iterates over files is practically
> random, so different builds will likely produce sdk-relocs files with
> lines in different order, even if otherwise the same. Sort the lines
> so the result is reproducible.
> 
> Signed-off-by: Fiona Klute <fiona.klute@gmx.de>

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
