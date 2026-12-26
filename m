Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC4E606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mRab71EW;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PWOhZvy3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D2F080C2A;
	Sat, 26 Dec 2026 21:23:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B39S9XLgDl5I; Sat, 26 Dec 2026 21:23:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2D45B80C10
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798320216;
	b=GnOM78OZO6gIjU7J6aUtt9bDEeWVAESDk7BhO9bsr3TmwGFRKZd92jYChfNfgJYK0x6t
	 5rS7PPsZmL0gzh2W1N3AwREc6EVbvPzKW12g5pZgJqvA4RWue29rEd2nfEVwzN8wRVCNm
	 5DWnG+RWlTuX2JeakLnMYR5+2Mr9cdcAvYnhtjfe1XbJdLbqCKhu+KvUUI2We0n1HEboj
	 AU+MkpcjF7qD0ZGCpoF9dPkbm6lzCta/7L8bxYNuL9KqGu7zLJhkuxeWZaEmbGmsiXBDI
	 pM32kQj6MJ8i9lohyAPyIebycy4dWsAtrwgp0xEJRGqMo6PD5V/lSWOSNNwp+gW7Ozw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798320216;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=BMEN2FkIDtWwvODj0DODZx6RNhplWnbaCN3+SKAkqy0=;
	b=pSoDkZDmPgEOosjyRRl7bn7mGC/d4z5w7g5vKpS5sQ70rWpnoERQKmjIuZg2loqa3u8X
	 HQjXH9il4cBfoUM0vJnGy4/G2HSEqii9gzq4u0uKPKQJp+I6WelFW0tljAt3iUsF+5+Mh
	 iNLOebnYMfCZeoRg64sbP1CyTR9jNL52VSXHX+N4eyVHssQj43VHqDKermzWIwUyhFzls
	 t0hiAOLfJxpb5x/9JvXUKlvUpEy9PVGutfTxmEGLbQLbtA+mQK3Z5KW94LqYrqoZBVhzb
	 p6sWtrqt07OLYmfrl9tq1dKy9/cAFewN2rtnx7pBK3m6JS2pcTx3LH08qFABIFOdDhA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798320216;
	bh=BMEN2FkIDtWwvODj0DODZx6RNhplWnbaCN3+SKAkqy0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mRab71EWnbBV6MveK3uzMQBYc6YKCzRfP2N+5uu2/FMS8tjeCN5vfiFlMjBX7ckT8
	 goDEZ3dyEQRSinCCxuOiNfW7vGU2u2hQqDwJJAyJrTuVC0KNzBvR09nNCPYF8jDvo9
	 vDzv3fx6QYK/Q6dC15K4IclWXz1mVhCKlUPPeEtXD7Y8xpW37nq7+1Wfynvl2RdfTs
	 2wIYuoyXBLYILhqVDmtLma7E6KdieI058dbkAv2fgsCmpgIFNpuloC7VMJdoXurnd6
	 7pOuvFND3hy9srw9AtxLhkhW7pbvg6FDMdd3s2YV4dvwCZVfIDvuM7Z4lSCfxKFqlN
	 aEPziQ7WtxByA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2D45B80C10;
	Sat, 26 Dec 2026 21:23:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C128C266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:23:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A714F405B3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:23:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iV3A9ZUHlRbz for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:23:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 969F0404F2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=PWOhZvy3
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 969F0404F2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:23:31 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hZEexAMZJct6mhZEexJN3W; Sat, 26 Dec 2026 22:23:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798320209; bh=BNkr3WS8yxLPtReaCOMFmwvlw5FdoX5vus7T/Qo6wYE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=PWOhZvy3wxX3kBUvWbSsJeEwl9auA2HlVsk9Lui+Na17TtvNX7ZdAhZHZYiE2W7nM
 2J90u5sKUaLcx9tHQcvywhSSNqB+JQFZGhA03WgVqCKMlixD2Wl6lMDA3Bbniqq+GL
 CNh0QmG9+WEitBitJFK1uHiFgX2RHSazIkuAH5AaU7MG+8TmthfHJm4QpfSnNmEZpN
 4JvMb117OLTI7sc9GCTjg1lpdinvGT9bKtcjl7S3L77uYqeOcDjnzomIkQpUxblU1q
 HuSicAaKghhJOmRxkhpZvVzmJti3iCYiGSUMtLAEhusT8a2qJ8c5p3SU/TGSiaffEf
 VdB1eyREPmXQA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Sergey Matyukevich <geomatsi@gmail.com>,
 Lubomir Rintel <lkundrak@v3.sk>, Julien Olivain <ju.o@free.fr>,
 Kanak Shilledar <kanakshilledar@gmail.com>,
 Jan Kraval <jan.kraval@gmail.com>,
 Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sat, 26 Dec 2026 22:23:28 +0100
Message-ID: <20261226212328.3692561-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJ7Jmvszi8ar4+HErRuSqfawqWAvkU41IkA1ByjD9A3WGv7bvZouPuORkCwu7GxkvvYeeVJOrpwv1df0/y3CqhHP+ymBbh7OHYLzsD440fFnXbfzb5FT
 50xuA0grelCaZuMZyyFM6KhUcn+DIn5ECACMrzRQMaQGYQgeCDL7jLKpt8EbyISJonHm54xvGGv5heOM7HYyv3WcNXQ+4efeehn2ze4QQdSB3sNUHAhkGM1P
 iw9duL7u4knJ7cG2mTYbhOLiuwCPSayMu4L5virr/dKhkDIUYsln3wYoc3Dam9CF1B4fSdbMKG553xjWcPtYqNvIPCqPKZgT1T8Cf+LGLeVbyldU5NgtRpVd
 iPFy3kCnMjqdyL5+UPzi9ZMa1Fz3vJd8sIxizNL1oE7BZoevSYL1XffQHwCZURLB6Shfs4BsBnYa10/mRPsrK1VGVs7/1F1i4zDU4fOPVXiR0RwpNRRIHSGh
 cPSelRNj+/X6kG45gm22mBvWNLyr5oLVncyfvGxbVfbzzr2LUFIopZ1zQSKDGj1p29NcjakbelCTCml1D51eM2PwR/VrdN8ET78QJtv3I5j6U1ozJ1eM/EbX
 qpTIehxQcPRcZYtFRBK43oVxrPAkXy66S/ZVUNGh+DY5tl9zb9x0KWW3wl2u8pHlbxkPApmsDWBYk9kw4cKGbjLF/x8AC9MGY+bYk+8RGjlllwNizCYQfHH4
 e9B8vktB+u4=
Subject: Re: [Buildroot] [PATCH v2 01/19] package/wpa_supplicant: let
 wpa_cli save the config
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

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
