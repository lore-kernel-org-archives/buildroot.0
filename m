Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382EA606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WFL1BF9M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YqN7z5ar
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0638360BC8;
	Thu, 24 Dec 2026 00:04:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DE02i8i8aCp3; Thu, 24 Dec 2026 00:04:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 198D660B92
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070643;
	b=lQL798vdbeSMKuExOXrifU4N9UPB8ck2Y0L4/LC09RtEQ8WiJ1IbmlYffM8fl/11JpYo
	 SVZIvuH7hgeliqQHATV9O90IHjaQZHKExW9dRs6wavsePgoBp3ox6rR+9EKJwFpEOQPu/
	 PvWmB2JRL3XF4cs7b+l5dbE5XG/4cYHNaJboOrzwoQrzwBgUqHsq9dh79gR/WRVd5WDlb
	 UWSbKaKN7CYqdTKrpiVbnZkRtjj0V9mr9DKc4tiG5OIw6rsQU671OzZLNCVcy0dVA4ymm
	 QeL5+AR3zUpu/BZKGuvy9bsrhaH6cl09vgKD8EIeFdlStXQIkkorPWG8vbO+sYBtAUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070643;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=5DKsyEbIjwRHmF7vIw3WP1Zo0FHULMzITx6fFOENt3s=;
	b=I97lDwF8bOg23Rs/T128TK+Y4zM7C/HSqrcQr4hh1rBJfsymjrsidtgbntzkx+oFSfRZ
	 Ep8A7/BrbYnaKv5f/HIluFlW1xyn82vBQQM9alFKyNPbqPRLUrclvJCmOgCVSrYhOCGsD
	 VJbf9jJSNSO+y6Ejk3uKYvM8rQ/zxg3Y/EDqH1FmAiXudXar6bfRrb7XDv/aaq4seCRxO
	 TT3Pa2LsyF6YIHOVAt5CqX5stjlqTcQUM7Bw1nakEzrZqfJnRfFuu8lwLZFS+NkznozEA
	 chUQu4Jmgw++MNa0EtMxQj/3NXnBPDafjRAen8vHP70id7jpr84hvvYGsEofNcMR9Fg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070643;
	bh=5DKsyEbIjwRHmF7vIw3WP1Zo0FHULMzITx6fFOENt3s=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WFL1BF9MEFFMRNGma0zPPAMoefpK8HiBd5lOEX+qj4F0+kMJPxgBpUfB2ebl+iA1X
	 OtuIxMTIHAabaoo/v3XFz21xdO7ZDNhsqH5DqAGMaQc9MmaxfTjruwe15gJ0rWRrJH
	 jxKczELWFTlGt60YmmS/RyydoO38rBYxna5dP7R+oGS0eQbECdabmMA+IbXAEaj+u8
	 5559h+MBzYSwAdPkWWaagd96yi/GwW+xXZS9a3MnULecNF8XVJ8tlkCqYricjr8YBh
	 1ppjts+czQ9BOg1UJQRaaoEK+CrRuhjLAZvcjFd1QHc4Fl6qRaIFdjmuP4SaLOdiQf
	 VeLrDCcpXElfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 198D660B92;
	Thu, 24 Dec 2026 00:04:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F5631A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6558A40B3F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tq-tphRYeYNz for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:03:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AD99340705
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=YqN7z5ar
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AD99340705
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:53 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWJBxT939FSE1gWJDxQ8a5; Thu, 24 Dec 2026 01:03:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070631; bh=SH7n7Hvn3c41uJft1MG95NSe5jyUM7OwX7Rci6xxsmk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=YqN7z5arKmjySH5ritz2M7NoV2IK8xyjNO+D6CVaVeLJkLCYmfsYbXaa9nMycikhM
 HMgF+qXV2j2KQEMl9fvIOn8wvkZCXVqi54gWZdtljpjRvBF5oKICgxPgZuGGRtd4oP
 vQ3gfWuNJlsBUA5a2Wf/TGz8zj1Gik6BbvNbmR20FpDliYJglo+BrQmON0FvRdW76V
 /niebAj5CELl9MMBIF18TCewUVP0eCMuJpfiEzVrnVekVKCLg0L/I5SX6dPDdvosx5
 MdBFUl7SA8JtCc0OWqrtlqIYHpeVctq83Kt5Z/IWyOLZKhZpMM9nSZBmHJhLNxffUs
 Cz6RdCVfZb0+A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Peter Seiderer <ps.report@gmx.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20251218200628.2615661-1-ps.report@gmx.net>
References: <20251218200628.2615661-1-ps.report@gmx.net>
Message-ID: <179807063121.901642.6155011587159196877@benettiengineering.com>
Date: Thu, 24 Dec 2026 01:03:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAS5NIR6VoHjSkhOVxFN7jLlAiVNEfIueXXMlw/E/XuNbzD5eFr95o2IonbRhVOViLN4AK/uDxN/3g5fpaAguFcKmVhxZ6iJCRQOPrizJyDYbIyCjxKt
 Gwi0/ImTX/HmbtUJHVofNC17j9/hXVTTIX2VbslCBgWTBvBemc9hKLlNrx/RbgI7LVU05Dvb4CGGzSRU75ftRzSOefHW3TzaW1sSH5so8OjDmW8xHKfibhgH
 YNyX0m6aoDml6H30UDccX9OenmhWOZxkQJXaKTpJY7M=
Subject: Re: [Buildroot] [PATCH] support/scripts/pkg-stats: use
 BR2_VERSION_FULL instead of raw commit hash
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

Hi Peter,

> +    br_version_full = os.getenv('BR2_VERSION_FULL', 'unknown')

Using the exported value makes sense for release tarballs. I exercised
the HTML and JSON writers with BR2_VERSION_FULL=2026.11 and both
reported that version. With the variable unset, both printed 'unknown',
even in a Git checkout. Could you fall back to the existing Git lookup
for direct invocations and handle the no-Git case gracefully?

> +             'br_version_full': br_version_full,

This also removes the existing commit key from the JSON interface.
Please keep it for consumers that expect a commit ID, using null when
unavailable, and add the version separately.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
