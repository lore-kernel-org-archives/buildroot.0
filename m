Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D8E606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 09:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HKPQ5sOD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D6FD60B19;
	Thu, 24 Dec 2026 09:52:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dTW30D_Ss3cf; Thu, 24 Dec 2026 09:52:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5A2D560B1F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798105974;
	b=EqBND7BmHBcoYYTaljb0xh7ulbOWZ1mpO1+LZYCVYlFrFLEdOXH7wU8cplZgyTjKvKh1
	 P1paLyhA04ch8sHDq5tD/UtAf2uUzkiYNpNGN/GKcnQhwg3U1kxU1Fot/z4La3cye/z0d
	 CCxEADG3gPjtFUZazvlUudBDYvC49npsxTNP9WyuSS4WIOQ1HFQFjQeFQuxGHcydg5Mrq
	 R+aSxkegMJ5hsG34lx32hb8ru43fH0y1spgrcdROHuF7i5Bx47mB5hOf7ixL/8/chsIt0
	 XSoLebNTSGD+OK6BOEWYUk60odbJ4s6R3HuA/i8VGkxE37p82MKSPgaPyVCy0ph0nEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798105974;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 To:Cc:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Disposition:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=jL3rYy9c8B1AYa8mrKlBOX14I4Tk+IRU0FVkUU3zVVg=;
	b=IRNUx8RpgpOx4O9aLtKyMVVd3drXEznjk7Ppd+joZuuo/49MLRfFYJbgrPv2teFmtgCU
	 C40oqNoJcAF3WEXt48SqyYOZ7aE7ZYa43kouZ6HjKGe7tRD9/KrnPZ9UKEaDj5zj18n4a
	 VZLH2qOdU7Vu2cfjgbhKYIRe/Jf5ihGSwy07m62lSQ8Y7PPHPItzmBzJIPhpHf7Dlen6m
	 wdcwnOnmBUIkZ7don2hsTl13A5zk1w68rcuStqsj6nljnpAaiy7382cVN6ZgAaLuhaiuC
	 WMkHAZD2xd0597Ow4etJUnOJpHlmKeXWQnVTpBvJhFfrMTeo1ACPTV+j0e1GiPviJcA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798105974;
	bh=jL3rYy9c8B1AYa8mrKlBOX14I4Tk+IRU0FVkUU3zVVg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=HKPQ5sODHKIXw+ksmO9JyD/zSqLDFcJX7kpQ/wUC+oakG31I9reSMpjDra2ZTXBqY
	 qlAN6qz7Wwpaocsal7H8bBzUHbq+UC9PlkJJiZYwNtgJGk+QnP+TUJR8AC/vZ5tvEi
	 n/U9iVbxU+9bZC6NxSphPTMVLZ35L+NU++PmRWg/14OtCZqel0qMNTgyzbV3Qjvk+h
	 BGHrVDwS8X13ib6vi8tugaNhPz2b/sOzZENkWpR37xLFhmBKPECu4nOZOL0PNBTnCH
	 HBnvkyQdVhikyFdxu8gg66i41a9OMLnbpN/UrfX5mQVq8ZVav/ZEYXprN7twfGSUvX
	 ldZPZbx2vDT3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5A2D560B1F;
	Thu, 24 Dec 2026 09:52:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D5826C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:52:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7339281088
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:52:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CU0uuYOElu4r for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 09:52:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6F0A980BE9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=89.238.66.15;
 helo=helium.openadk.org; envelope-from=wbx@openadk.org; receiver=<UNKNOWN> 
Received: from helium.openadk.org (helium.openadk.org [89.238.66.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6F0A980BE9
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:52:51 +0000 (UTC)
Received: from waldemar-brodkorb.de
 (ipservice-092-208-068-011.092.208.pools.vodafone-ip.de [92.208.68.11])
 by helium.openadk.org (Postfix) with ESMTPSA id 6E34D31E0726;
 Thu, 24 Dec 2026 10:52:48 +0100 (CET)
Date: Thu, 24 Dec 2026 10:52:40 +0100
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Message-ID: <ayzraDXnyIIVedWk@waldemar-brodkorb.de>
Mail-Followup-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
 <0d852c221420bc7b987b3decadb829761dcbcb78.1798062664.git.giulio.benetti@benettiengineering.com>
 <ayzlrGartNqJ625g@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ayzlrGartNqJ625g@windsurf>
Subject: Re: [Buildroot] [PATCH 02/10] package/tinyproxy: fix build with
 uClibc-ng
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Waldemar Brodkorb via buildroot <buildroot@buildroot.org>
Reply-To: Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,
Thomas Petazzoni via buildroot wrote,

> On Wed, Dec 23, 2026 at 10:51:26PM +0100, Giulio Benetti wrote:
> > loop.c includes pthread.h before the configuration header defines
> > _GNU_SOURCE. This exposes copy_file_range() without the definition
> > of off_t in unistd.h. Include common.h first so the C library sees
> > the same feature test macros in all headers.
> > 
> > Fixes:
> > https://autobuild.buildroot.org/results/29dc13130a0682c5c0c65bf4b1241d8b3a968371
> > 
> > Fixes: 32ca386dab8c ("package/tinyproxy: bump to version 1.11.0")
> > Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> 
> You got some skeptical feedback from upstream on this one. And indeed,
> it's odd for a uClibc header to expose some function prototypes under
> certain conditions, without having the necessary type definitions
> under the same conditions.
> 
> Even though including common.h everywhere would seem logical as well
> regardless.

I couldn't reproduce the failure with latest uClibc-ng git.
So it seems to be fixed.

best regards
 Waldemar
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
