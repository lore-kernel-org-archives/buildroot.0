Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6141F606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n1lzrVET;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cNxXGeNc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 35DB5810A3;
	Wed, 23 Dec 2026 21:50:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aFemi-_nji2n; Wed, 23 Dec 2026 21:50:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6236280F6F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062639;
	b=mu4lpMFEqrzrjh4FPmuPGUWo935nDy/iTY7ErILHATMBzPMPTGAlxDIhwV6520mGRv5a
	 +wmcKfD41RO/Q4bWu5Kemv58hA1VXyckUfIJt4L26XzHVSiHbfX/ttOGVjqnj5HOcoPNF
	 ORo38nRRS7RJuidXn1ZghNiN3C+8g/GXSKRQhhiiCJi/IsrPLnQan7XTbdtZ+qpsCRPWk
	 mpChg2hxcrT14k7j4P1TTNKt8qRENIVCxUTP7icYtDnpiC5GabX5rJAE78F71xC9M4K6l
	 ZGUCCC+cO+8COYNtW9lZG8pbYqzPGtYgn+QX+sObDWHsRPQgAMImNxcTY1UYfn3H7Lw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062639;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=iuO3RFE05bm1Ew8oT8QvjbwkrDiYn3ehj7Hmimbw8NE=;
	b=HMkOv08cGixolosdj3m+N/i9GLgzmDlQEJs/Oxb5bmgDLkH30EYC/KKYhXb18D9xT2XH
	 ++D5UckT16Lap1A6bA2te3DTDzab3zacAsZOU2LTh9JGSVeG3/sFMDwYppSBOuR4Sa9Fk
	 fF5UxN06o43hbiHd9pnE51bqbpNrxwNozLhRVb/eN/NzwMaNYmaqKLaauDgzAmfzsreCV
	 W00bo37P6T9BGfJUjvAAyBX4EpwMbiv7esc+l9C8M06KjqsU+A8InjF6gmmrGgyttE2X2
	 V9b1PhRvj3CM9h1Vonbqk5XNVlCe5KtY+UTeJlgbkqO977OG1O3rZYORIDxUy9THOKQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cNxXGeNc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062639;
	bh=iuO3RFE05bm1Ew8oT8QvjbwkrDiYn3ehj7Hmimbw8NE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n1lzrVET1vaI4530i7EE87kMWLujviYXKUf3K1Adl/Yv6Hbf3PG5WngjK7+XPvthf
	 cKzxrO6nTZUmcmhs8H3c8OGWQm57rlLywohxdBJubCcBV1qyyNu0YuhUoWsoLLhH6p
	 N5c0RTL7XQA2LGxIgpkS177nAPpOAtBQPGNfS+oewnX+v1s2LioOWy01hld95iXLwi
	 vwk45H8LjEtPo74P8QVBtZJJ/HpcZEOEV1p/4qkT+aKMUS4834J3sNHPcW9H019Sd0
	 vTJhc88SE+m+2oMF6T3wiP67mDp52+CUcxvZmHHgcRoVQOZjwjJ8zH0B0YEZdhvyxQ
	 nMsB8R2twOUBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6236280F6F;
	Wed, 23 Dec 2026 21:50:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DD3111A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C372580F6F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KX8teTHjudJB for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:50:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E345A80F51
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=cNxXGeNc
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E345A80F51
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:37 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUEHxpecmkTaPgUEHxQkVK; Wed, 23 Dec 2026 22:50:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062637; bh=9Bobwcjld9CYrM/lw5De7MRuvR3MUQbTNiI410LSh+M=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=cNxXGeNckhQE5R62FOicDRddtjxZTpfyRxmh02truaAUqhXSKp6Twc2pa7S1hzWnU
 UTkyb0kcmEOtV1uQdjVrll49bbphjfyqsoH+GNfOhP3Cw6tTDhBrn2DYSOdEaSEj/n
 KfkQAkUwUHWbPO1c1nXFlGH1VIpp9lH3RGed4Ts8cLazz0AHslKlUpAqRkUWDoQyVa
 4kD/uSQwT1I28DYKWl8owipW8uzhkXVTV4NUlMINWZ5qMUzlPbgXLD+7Y0iW9zRBGk
 BMrYCX+wCDATiKMyd9YgWNlo2NW5g2XCxC5U5cwc6L8kj15SgZnlt3uA+zpru6Via4
 wt1aSqzEHF/Wg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Luc BEAUFILS <luc.beaufils@savoirfairelinux.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250307153854.2597393-2-luc.beaufils@savoirfairelinux.com>
References: <20250307153854.2597393-1-luc.beaufils@savoirfairelinux.com>
 <20250307153854.2597393-2-luc.beaufils@savoirfairelinux.com>
Message-ID: <179806263737.1821916.13484570555972712623@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:50:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfB5aM7Z1722j2UGEtRlFTN9qT4um2ETbE+HNGZotamfuNKybr3QHVUoa6AvxtYFGqPI6hD2/GKAvvJXtEw567E77e93cULl5UK/gngP3ejDblCDhlZyf
 FRHNI3cxKDMIH9vw1XaOQDqPGHqJXjo3/JEQWHFK83grcHOvvQ2HcpN29qJnAwdrWSa0udMYZCO2syJlfy0uWJP0+LrPSVLroq4vSOEFR5j/hRNr+pQMSedG
 WVC3wQUXOmY6VMqKZIdFjfOwsstp/0AbHHikmSql7IN0GLoHdP1LFLv97Eg4dp33
Subject: Re: [Buildroot] [PATCH v3 1/2] package/byacc: add new package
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Luc,

> +HOST_BYACC_CONF_OPTS = --program-transform-name='s,^,b,'

I checked the LICENSE hash and built host-byacc in the reference
container. The installed host/bin/byacc reports 2.0 20220128 with -V,
and host-imx-cst from 2/2 used byacc to generate cst_parser.c.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
