Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C62E606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 09:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PE1xP3fW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3F51180A86;
	Tue, 29 Dec 2026 09:45:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oyQgfp5UNQ9c; Tue, 29 Dec 2026 09:45:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5A23C80A88
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798537534;
	b=FKFmiHknF+Ttc9v94fxulTxAyELP6FLHbgOK2DpcK1ctNI4r0pl2oteJ/lINGCCgGS+3
	 +ufp2LsO3GXl1r2XPKNU+yWn8uaO8Op52TTWo5h10d7Afn8UEwkVmkiXC2+fOZvnc5TeE
	 GJHZ6nryUa0IAD5occYaZ9rtDsTNL1Vpbi8ZyGbf6H8H/71339zJrIVGiWoBuV2zjwP5m
	 H+t+Yd0ord+2ZIZepJgFGu2hjthwwX5fWE2uKs9U4Zk+sOQHBt3kkoL77zCmlKG7V3fFr
	 5aKvUgNVA66/AQGGb2RBbMunCJ9EosZYEmHXZcCD6nCGfbhOhPbnsCcqEwUukT6vX6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798537534;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=HK7vyvfVMWjqEHlIEu8S4IpbB996Hh3SCZRCP1SWTss=;
	b=jtzz5BJwUPrjpHLmD9zmms8c8jTW3HUkhqTNSHWHj5KDTQEOQRQE9wJVLjgFoREmbQBx
	 lslc1I75ncL05G9sh5N6jB6iLhfivsR0Y82zr+dlD3Z7naGnZ7pdYP949kC+fKYe9O6zp
	 GIo5yMjUogcADTFNeq1BMz/zPeP8XiBZJsOT2pwIUGZW0ISGNAWn/+RYLd86/Yb8szOoi
	 saxSO6M3sf6r0Ch5T6C8aTQM6JXQqZF8jKkcMjfLGEVEe6AFJsYzJKlu3GtT1p+ey169n
	 fSWkvufvoHQfhZWPqFRfTeBk9mjgpti5HHAbiyGCa7n6z3d9D1XEy8xSozispBGI/mg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798537534;
	bh=HK7vyvfVMWjqEHlIEu8S4IpbB996Hh3SCZRCP1SWTss=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=PE1xP3fWJtLcc1Noe5EPAZ5Ow247oiWOOJ7JirMsVD6Dj8e7/eJGPcXYZ57/hLDQu
	 05CrcL532CkD37GzRw3kAYyZ9/Vej+uRY4Louo0qVT6HoUpKSPUgMNdmgzb4nAUky2
	 NBGRlnaDN/ICD4pJqB1dpJJN3VwSpOK/9hHQAdUqjK79ocQlZuRq9zbqljU9FQk8uc
	 5NVRAe80Xb7kHdRnmKntsdK9Vt5RDPZ+pYZKvqkJv8GCLU641JiRas1xsnlnDiTueU
	 Kam0OVbVoHtiSf1cuOVaUMaA/Lau8NrphekvxwiGn4PGBQLhuME5/SvR2Jygh6h7VR
	 AXjPmtvsElB5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5A23C80A88;
	Tue, 29 Dec 2026 09:45:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 12BCE3D9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:45:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ECBDC80A88
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:45:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ctuIui292bXe for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 09:45:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F3A9080A86
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F3A9080A86
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:45:31 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 738A84E41B1D
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 09:45:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3818560772;
 Tue, 29 Dec 2026 09:45:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A6A4F11550051; Tue, 29 Dec 2026 10:45:27 +0100 (CET)
Date: Tue, 29 Dec 2026 10:45:26 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>, 
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Dylan Bespalko <dylan.bespalko@gmail.com>
Message-ID: <azOBDbDNqL1RMuDM@windsurf>
References: <20261209105712.154171-1-angelo.compagnucci@gmail.com>
 <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v7 0/5] package/python-pyside6: new package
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

Hello,

On Thu, Dec 10, 2026 at 04:11:07PM +0100, Angelo Compagnucci wrote:

> This series adds PySide6, the Python bindings of Qt6, and Shiboken6,
> the generator that builds them. It also lets the Qt display of
> python-matplotlib use PySide6 with Qt6.

Thanks for your work on this, together with Dylan. Overall it looks
good, I only have a few questions, I'll reply to the individual
patches with my questions.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
