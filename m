Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25B0606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 09:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PKZSumT6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B4C5C80702;
	Wed, 30 Dec 2026 09:07:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SG5LOsM36rRG; Wed, 30 Dec 2026 09:07:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CD9B580710
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798621650;
	b=dLHBlPT2mxt6vxbpOyEjPXAn72dQwHo6ftkPHGatgc7M5qrPEaPtW9i9T6Arn60IRFxn
	 9iEA4M1YLzcOCdBTXgR45XEvHkKb3HsLw0lfDU/I/ZsIoRACneIBScGhVhMTsF48t7B8p
	 z+UrbhVDVXe69LUlQAMAki+kUZC0JjUfinOFLmxyJK5JQ5xrJewUH1Gs1rZgBgEAE6bgp
	 Z2Z1WsFsGXMrFChADQsarlHXleWHsomVOPBLDGARSs1n6CE+87sw1eJN92zRckPZs9pYQ
	 Ne5FWLRR6YaQMFX0WULU1xYThVut56X7puabyxCOPakRl3JEy+v2xQP/MKBg5fJwH1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798621650;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:To:Cc:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=LGtl4bimhPD+zfPdYkKXnhj5t1uauRkfrZxV9eHPIV8=;
	b=X97Y17MZ9IOfLBwuKp3EOQkdD46QOc1u9CSQsY0ydFEgH7pBfiACYWSYtAfKRBGDi4WV
	 t9pgm2dDw9+Yilo0CfakrSO+UpyIN0iikjk9rslV4qlmp3qDdLONVHz5N7OQueAuiayv6
	 Wnw6wP5xqthKscLx5UAUhErArXuuc0MND1qDqeF46XzC5p0+LfODsFVqF0PzQKWXLrri8
	 T3bpUEnnuzBVWYsRAEuQJjZWTftwU7PFjK5g6Wz/3GOFR2DAjOsc0IL/VknJM4uhomG4A
	 6weuSPU+RM/A8Z/x9irqAwIb44+3T0sAgSNokEeArQ/ykVl0gBIY7Df8HM4/8uiUVsQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798621650;
	bh=LGtl4bimhPD+zfPdYkKXnhj5t1uauRkfrZxV9eHPIV8=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=PKZSumT6ht2SL/ZRCGSnUzuo4bo3SorbjsX3xIetEMcsTrR5N7va01IdUf3VlvlzV
	 0t2ifFXXrDwK1RApw9CvwO9dwGNnG5D62dGEZ+lwT5mPPRw47zUCs3qRQ8e1e3nq+T
	 Eb9+z28ywT38q+I35rilXkWs6acDSI9u5U73N+/ZvzkIgBKcCIuJ2D+fXF623gtOFt
	 ezsp2fyFBySDTzemlNSZC0TSOJtD1k9gFR+kudfhfCYvowh+5PkbRQ3H8G3nJ4zIJt
	 AjWDRlDYl5yjHM5xHFJzrvSbHFG0F1UpcOPCCuNNiVfoTq7Rc9czSpqgfKl+AhTf63
	 cqJ2w0vzrUPgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD9B580710;
	Wed, 30 Dec 2026 09:07:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B24C0D3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:07:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9DBFE403FF
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:07:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MfPS5ioKKmeP for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 09:07:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AB1A8403F5
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=thomas.perale@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AB1A8403F5
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:07:26 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4f16b07fb09so1696568f8f.3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 01:07:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798621644; x=1799226444;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YhQLaTbYVBzkhAXiy6N0q+LjLQMGJurXN6+fFZ8hQcA=;
 b=Ivwf2yLfOi6T29yiRRCt16IQLvn58qRMc7SZKynPNRm60wgAOmH0nxmoWx0G0MzYJ7
 jp9kufoF/eBzZnd0SCSxQXnyJbUPTXONDyOf8kOkj3NazA2thEnEpLmsHh4zQFfHRKtN
 UpKc5V5ggRrQgeoK3lfM7eeaoHOybIzmE1av+5TskTcwuXfviQeoOUguS80xrKBe05j4
 2trhnmUhRQAkjtx+uN9ph7LR2XOwBgaUmyY8w9NR0pMaZJTmnLue+bKSSuNYOvlQxK1/
 D73ulX/kbWyRIZnas6FfGkyaWiIF0FeUHSH5VY96w4RUMXfySR8Py8ORmLxbQr8gq+Lb
 2m9w==
X-Forwarded-Encrypted: i=1;
 AL+hErFElaoy9fmiZOlAoBAoQIMEvUpD97DMHIcQHO9A/lq1CUDzkeOXt7DFiSic+ICCujA9NWD8GzuWbJk=@buildroot.org
X-Gm-Message-State: AB4q+uHHT0i6z2GOFimFk8FzTlVXnRIMASgQZrBEwPqxDE8+MnA4UCxx
 6vlU5zWoUA8qHGzOi4aAw6W72+rzPAwpZBe1hA4525PC0ET+6CVhFaXbi0ilxYLU5Lo=
X-Gm-Gg: AZFdTZfMNr0zkSaVAT+am27+U8ieNN5fKITH9RCqQWc5S9AVlCujm0RPvlW1kiVIbnH
 7vrjcA/P10/kZQccKZ7kFeHIc3JVEBi1AWAUusiencN/k6kmAEv2d1RPVdnrYXd9BeJs3Gh+X3v
 GBJ9+aiV22OWSEjFSf9s4uoc79vdCr7qHWczihvPlvXjpI8ZIsHjKkRS07e9d4hLbI2q42Fb7s8
 pmIZpUNP4hIxRsivjdY9JI0HVXugZravSL3QJo+Yyluo+g0EDsbOM6t8GpY9IRMiuohAo2Dbbl/
 482TyzEaFLmNzDU9BPKgdhNkHv+8cjL3DBoHsJwGe14tl5/SxTP606QSv/Lz/8pIDFmcOv/qAqH
 tIJn1vCOK4QCEflDLigk4ezVmcBxlFFcUxeElOzeT9ygCw5cWn4A+54WzSIj/T6ynwh3mEOPb1F
 5EN0aSfud5pgvVgOCoKFA5HIWHmIRDjL1oi4nHOv8kLSSgbDeM9ctTsxR44Mot2TZnbUzoHyIb4
 9uPHDXojx92lyEz07s3iL+RtrNPEypBQfaINJmAbMggBVJ322s4a+7Xo/lbuvF2lpTnw0njoYu8
 +mRb7foL5gGZn+OF3cnWWoGZhVSqeslIZR6Xm1wyWokP
X-Received: by 2002:a05:6000:1a8a:b0:4f1:44e6:54b with SMTP id
 ffacd0b85a97d-4f144e60665mr31611197f8f.0.1798621644469; 
 Wed, 30 Dec 2026 01:07:24 -0800 (PST)
Received: from arch ([212.233.52.172]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff4c22bf5sm58828429f8f.54.2026.12.30.01.07.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 01:07:24 -0800 (PST)
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Thomas Perale <thomas.perale@mind.be>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Date: Wed, 30 Dec 2026 10:07:23 +0100
Message-ID: <20261230090723.14058-1-thomas.perale@mind.be>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <azKMgKfUejxjk-Ll@windsurf>
References: <azKMgKfUejxjk-Ll@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 2025.02.x] package/util-linux-libs: add the
 util-linux library CVE fixes
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Perale via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Perale <thomas.perale@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio, Thomas,

This issue has been discussed during the last DeveloperDays with some potential
solutions listed here [1].

The idea is to have an infrastructure/variable that allows to point to the
actual package that will be used by the `pkg-patch-hash-dirs` helper.

I think adding a new variable on top of `_RAWNAME` was the best solution.

I had started working on something but ran into an issue with host packages and
didn't finish it. I will try to find my work back.

Another solution to avoid copying patches, that has been used in the past, is
to move the patches into a version sub-directory `packages/util-linux/2.41.6/`
and have a link to this dir in the `packages/util-linux-libs/2.41.6/`
directory (see [2]).

Best regards,
PERALE Thomas

[1] https://elinux.org/Buildroot:DeveloperDaysELCE2026#Shared_patch_directory_issue_for_packages_with_variant_such_as_libglib2/libglib2-bootstrap,_util-linux/util-linux-libs,_..._(tperale)
[2] 11aa1cfa5af9a77a0a9f726bd38f1b7db659c0bf - package/{gobject-introspection, libglib2}: bump to {1.82.0, 2.82.4}

In reply of:
> On Mon, Dec 28, 2026 at 05:10:40PM +0100, Giulio Benetti wrote:
> > util-linux-libs builds the same sources as util-linux, but from its own
> > patch directory, so the security fixes added to util-linux for libblkid,
> > libmount and lib/loopdev.c were never applied to util-linux-libs:
> > CVE-2026-27456, CVE-2026-53612, CVE-2026-53613, CVE-2026-53614 and
> > CVE-2026-13595. util-linux-libs only installs to staging, but other
> > packages build against its libraries, and link them in static builds.
> 
> Shouldn't we somehow share the patches between util-linux and
> util-linux-libs?
> 
> Thomas
> -- 
> Thomas Petazzoni, co-owner and CEO, Bootlin
> Embedded Linux and Kernel engineering and training
> https://bootlin.com
> _______________________________________________
> buildroot mailing list
> buildroot@buildroot.org
> https://lists.buildroot.org/mailman/listinfo/buildroot


_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
