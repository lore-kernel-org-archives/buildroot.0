Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1645606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 23:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=c8/6M5qL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=i+Lrjag5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A1E940D08;
	Wed, 23 Dec 2026 23:00:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qnX6mM8KwahJ; Wed, 23 Dec 2026 23:00:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5739040D06
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066849;
	b=W0iyZnL4wVZP6WRnpJZg+9aVcKwzAGocB337KWtGHwRc+BqF8kARF7IxccPZqZMeNEy+
	 mOrAKYv3JVmPgCEiCcrAwQxwP2XNnldH5fJGEp7i4dIf9YMRnENFFQqm/pACamTmM2xMj
	 xFq2sBqiJMejapC+eGwop9X+zkNEiiE1Cdx6D9MNDDgW0qbdceVsuds7DTsesACI61AgB
	 4CpsXsGfMM3uj5UuR3iki5POIk86xf+HNQlk++PghqxQrxCXVTxkdhv3+WTalU2ycDhwK
	 I/YntsXdz/rVOkLkWzNqeVc952gDXmBSwr06v0R/uL6ZZcDLjy/MzXHoeSdrY43l1XA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066849;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=XOdO9YmZSRE3FN/Y8kTMhuETWDKk8NNzLYhSplBJzzA=;
	b=IGZ1neALhUVPdfpEc3lAgEM4wvY02UNfnNd5eykxyWWwekR2br/Ij1BIUUVWdg+4FVIN
	 T+GaUcWdld549OBiQQgzZOqYu3vIa38jSgvPa/MCF95vSZaR5AsrgZy/Q1Tcio4Y1cvMx
	 adBgYWMrLLSIv0kY6sPajMpKJxczQTfaPK8Tv4kVyctTkxPypjZwgiGrOx0z9NiQJK0y3
	 I0m9sgScbCjzlbwjQ6EkO5bYb4uW46wprk3YrdiNBBEucYt+dHt1POzi0EAbQtjy65m3u
	 Mo8iyGsyr0nhoCjeV6aAbchQwt9Ejm40kwGNxkyTyRjOXBoMGqSevynGKSugIwGpQ0Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066849;
	bh=XOdO9YmZSRE3FN/Y8kTMhuETWDKk8NNzLYhSplBJzzA=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c8/6M5qLywwx0ZZ8SVf0PtAtWGxoEx3tj0LoR1wP0BI3behTwKuIiXXZSqjzXF5qx
	 7jrcWRlb/lWwGlBMAaBj4o1Ea1BSUY65gii9/zA0drUFUbhffIk5zO8dqPeBdky1tX
	 Ip56W6Ukn1ZaQ8Q8+LEo8nrOD2cjzv7cXk3wwbljYq9qnexlm0I3Pn/GUjElBdR1Vw
	 El1Uafd8o4llzmdmHkgaspQz1ykUQmg/67Wx3UdQDCU9GJBbEJCnvBisYljqZRtpFw
	 ifgz86cRAnflr/fldRsD1EEZUN2D0XPXdf4JNEsk0H9pomX/sArZc49U+EmuBRjtue
	 V6D5GH/11FAsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5739040D06;
	Wed, 23 Dec 2026 23:00:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2319C2A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 15030606FD
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5OPq1ilKkfoW for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 23:00:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 10877606F5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.166
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.166;
 helo=smtpcmd14166.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=i+Lrjag5
Received: from smtpcmd14166.aruba.it (smtpcmd14166.aruba.it [62.149.156.166])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 10877606F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:43 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVK3xSigJFSE1gVK5xPxBz; Thu, 24 Dec 2026 00:00:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066841; bh=3C3rU5OS2GE86OLo45CqvK2WNGqyXgUze4YubiFCUTE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=i+Lrjag5s1f1KUPba82R5gb2HCquouenM5If2C35rIiegduHxdeMp5M4zjEBaNBva
 Kxs+7PET2DqXiwYVJ7JodGgGX83Fo//LGX8P5UvU8LsQ8FkwWuOVgsmmTv5gWb2X23
 G0aCdG1wuP3BBnN1U/ZjXZwCIkwnieahXvTR3hvvP/ob/P66KdXeTE5VsGkyQUX2I5
 a5I8V0g4edmtI/6+8/48xuK/DGmugyWn9391/d119vG32Fl8f633QP2AuHaLTZiA8Y
 rbcpRgCv6B4Mp82O3UbKNBuA9tytnc16sYW1wPNIHzQDhAwuMQx9+FI+L0fkgepLkN
 dVTbCGCUdDoQQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20251001002004.3178942-1-james.hilliard1@gmail.com>
References: <20251001002004.3178942-1-james.hilliard1@gmail.com>
Message-ID: <179806684147.1224430.2398524819493257328@benettiengineering.com>
Date: Thu, 24 Dec 2026 00:00:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCuDUwvdU9ddILyZtF+15q/eqnZwgqrFgb/8O5rBHGZMOhadCzouYldR61CBRF+hNa6lwE8xRczNE4lV9RDcz4+l+jGLwD+QGsZPKBEYWSe0Te0bj5HC
 ZZwMzcliiwQ1LiR1//B8Pb/zK0piNy4D5Bsnhk2nJlYTzl0X0byxfTW38cO3oDaER8eCFS0XQGhQygUNfiPbTfHPy5Bf/kzZxvRkhHGoIWDLXfNtNQ93rmxs
 08h1tE7xsej1F48/XPl9lm73VtD/eAuWxVWqa73pf+w=
Subject: Re: [Buildroot] [PATCH 1/1] utils/scanpypi: refactor to improve
 package updates and error handling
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

> +            self.lines[idx] = line

I exercised Makefile.load(), the license_files setter and save() with a
two-line PYTHON_TEST_LICENSE_FILES assignment. Changing it to a single
file replaced the first line but left the old indented second line in
the .mk file. Please replace the entire continued assignment and add a
round-trip test covering a multiline list becoming a single entry.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
