Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DE6606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 23:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UfchsHBg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Rfy/obIT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 791A860652;
	Thu, 24 Dec 2026 23:24:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BmQ3-eVG7lHc; Thu, 24 Dec 2026 23:24:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7B85B6068A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798154657;
	b=O+0tNiGXx8pvOajlKNw6tTkhCRb6kzogcIFbRSWL1gVy812eJqfqkCRGj/cZ4i9vubLA
	 19mAsJLj20A0jSNSiRlTyVNvp8kXITsNnOkV3gLMba5JbvSJUOzRd8O/7joxx5vO05q+y
	 IG9pBKd0p2aT5Td9CLF8s9RG0N4uQTGj+2xL4pjJoau62PeTsiS+r/miwA3nZGEQDu/cR
	 oE5Je1Q7bYFTRb9JSPMRcoZkAQVotz50Xn1qJd3GEIN9UyMUcLZyk29hqkeLKQGiRkqUz
	 NC6ibAmSPpEuICWJ0YKp4hJ2E2O/tDwe3t7P4OUI5sd6Yp3nKHlrREsGiJ9ls+1tavA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798154657;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=f0Qrfyr0NKcwi6xoPDoWbBjRMatsXSNBld2GNf4fIQY=;
	b=YSBS2QJBjUN7b7FfpnSA3i4frDOKT5RKbEx8tD1701fR43YfjUonUmVW8UsFKeA44Il/
	 OpDWlTjGoxswYvemx2XPzETUqSzz7r7jP2Mqn69YNjfZnOuIxDXYFKOWkqeWuwPwuDpqn
	 BrnKlZcJSJp2WXJjdoalYLMdVgeScmG+IB/427LwUNTM/84OayYGa5b2IYsymH7z9ZWO4
	 m9iEz+S6EhXT9nk8bfj/+LVT/kHpfIwOR6S6toBtkNEjA1c9Xf2NyHAzUk0WBjJYGC/s+
	 bbX9gNKRmfWUB+RbORZkimZVcghAwcdpYYP3gCY8e4NNblUxDWS7BQLa6M4cGyVZwrQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798154657;
	bh=f0Qrfyr0NKcwi6xoPDoWbBjRMatsXSNBld2GNf4fIQY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UfchsHBgM21cQkzDA8U+j5jnTFg/xKg6NiPpVTx2miNwJCKTdNReqKehqbhtiVbbm
	 wpQ8CQvelQQCpO3sxw3OnZCADdk1EN1edHWBp5mfs0ARKy0igXFFC12H8yH550Q9mj
	 aJ164eIOO4T4+JiuEc5DQ+kd5z8cqDFN1XHa3j+oAX8pH38t2UTmbu9y8waRT5uOqK
	 06R0XI8WLWEQI/slp212g7DYpjqpAxlAHLnQoIUxQ6wNYSbdEDor+yOugd6WCetfHC
	 hq4VCtYxNUkGESjMGXa4Nw9gRyVQRkduEydV5TN+2FJLvwK9zaj+2zdeXsJqYxv4Ya
	 5ZAa9t/R/f3Ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7B85B6068A;
	Thu, 24 Dec 2026 23:24:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 51B55330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3FB24405E9
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b-rSLwS5kn17 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 23:24:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2AD3F40412
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Rfy/obIT
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2AD3F40412
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:09 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gsAJx0dW1bYILgsAJxbuwH; Fri, 25 Dec 2026 00:24:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798154647; bh=dpTHBHrGzUJN8ECocHkKzrFvqgQkfBnB8wfpHKC76tQ=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Rfy/obIT8wcszQfEvm2M7QSZjoB8YOJuIlpkyVClJwBNIl3M5cLvkieWMbWBk8fK/
 5vNc7UeTWhSNHTMiyaASP62Up33g+149uQXe3hEf/5p8zrxlFhdaOVx7WZgNlmN3H5
 8xX6ceAHV3uKcvLUnI3kDQEF6CzGR/OaWsFknfzk7agsy8Uvb8I7A9idqRRmjXP3XK
 1SJSGGDZdOnpJcaAu5egHgcqH4YMA8dPXBOVu9ii0Ih47U3RDGS8pbA+uMCeXANx6K
 ISAaympQNd4qUQvsFnyG3LMxXKWtj/RtfF7eUURj9pWHMOzMVhGSg1qR9+V2rhVMKt
 yjlrDdatS+GPw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Brandon Maier <brandon.maier@collins.com>
Cc: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 00:24:05 +0100
Message-ID: <179815464567.3095649.17916690328332483005@benettiengineering.com>
In-Reply-To: <179812103049.3799525.2122370592050356913@benettiengineering.com>
References: <20240827-package-dirclean-rdep-v1-1-d5e4f79a4241@collins.com>
 <179812103049.3799525.2122370592050356913@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDEVb4K0GR4VAwZkQ/6gO4k9n2T2+E5bwfvnxOXf43Xn8Axe0MHSIQP77/qgJqUIuEZyxdkI0dmRhqJvakouyMVq63JvulwPJWRbW0NrEfBVEpGOhBPE
 9LpuE50QwQy6MKzSvNxxUNFq8cxi8qDkk0V+DIOu5pY5Ax6xf88yWxcUU72uo+JH2dq+2+jiB4OgnODHtqQ/01OmiDYsxntLi1eHJ+sWbQsjY+SzdgeOhcfR
 RR2LtWU4O8+X1LeS0SzfUUgNYQ+//1So0hkyKC7XG9E=
Subject: Re: [Buildroot] [PATCH 1/2] package/pkg-generic.mk: add
 '<pkg>-dirclean-rdepends' command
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

Hi Brandon, all,

I only looked at how this is implemented. The first question is whether
we want the command at all, and I should have asked that before giving
my Reviewed-by on 2/2. Please ignore that tag for now.

Brandon, how often do you need this, and is <pkg>-dirclean on a few
packages not enough?

For the maintainers: is this something you would take?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
