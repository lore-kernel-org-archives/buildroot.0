Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9B0606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 23:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F+8cKbPY;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=N5QDIv+w
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0DF7D60718;
	Thu, 24 Dec 2026 23:14:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i61Ys-EhVZIj; Thu, 24 Dec 2026 23:14:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 679D860703
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798154090;
	b=PZurTTuygRH3zSFHpBbmzm/CccGaLutqljsbS3+Z+T6t6XZrAj9xvVjXxphiwvn1LQQR
	 z1gOhVmO5pd5awpifmaqt6Enn/ftQyt2BIPqgbHhTHoFGg0Y7qN0r3LR5pNgDVu6O5ikS
	 bPQU+ncLu443w9rRSBOzSqRCP0kjQA0wY0enLVtBipan+Mg214KxKqYKB2APeVA3zsUg8
	 Dz0URGPWOO4M9T0y/arYELxXcKAzSZiVTLxXUFgdihA651nALySf/XijAC1TeGCxGusbA
	 B46OBJ22hpeK9wQcjRj8bit4Q9cPdFFEoO7j+Fl7UVE5+LFletTCZ6i1gAeYj6zS0kQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798154090;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=bEye83E6CdaSi3C0Nxg6+s1H5hk8pTvUD1AtsRIoQdA=;
	b=SvIEgAAxiBkCgjS5yMqPB3bK2yRd7VZOb+809r8K+CvhvQHqHa7/If4mkTJe9pIb7w9V
	 UHaxZgnzReaLdpImChUI6RSbOd9sLgpBQGTBY1evaLrkNVRA6756kdr3Ly0QZUSNSdV1r
	 2ucXAp/UccKT9BVqYkcdweE90jY7cggFjT9KqPlceffkiY97e7+TYSD/TJX9g0kCFh6Yl
	 G9gOwBg+bqMkh8s8tmmQ7LRQedwGHR+8FmjNUhhjs9j/bWe4AKHgvqYVcV5HSgizoAd1p
	 cNmmLu783GtYWfl3/9X+sW+GGvC3xYXOPs9BLQ7nmHEQY6FK63W6r2lhil8/qNP/+/w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798154090;
	bh=bEye83E6CdaSi3C0Nxg6+s1H5hk8pTvUD1AtsRIoQdA=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F+8cKbPYHrUb5sVbQ4zbE+d8HnRsAUX3bwmviv2Y8RKr4PJENS8JjBtNjh9heNdg5
	 7RQOLhyfUdHjDNePSYN6MPUGPlVMRW1TmO33vNADnEeHDgueHVSGlJ0Bf/k51Lg2Ue
	 gW/D8YLfgcVTfAzG/2QA5dMolA0M4xxrTGU18wcMCi23gu/EtoSUioEht34DDuy8R5
	 fK+UvX6EMYuZn5q9BDJG50N7aUMrtJzcrXHzy33ty5RU3F2JI7qHInwksHrGIlprv6
	 Z83a09tnxSDtJkUJ+rYt/1GmujMk509ZqUJwuNYHRrEAie9vCY07ci3OuQuxydqcOv
	 uDGaFRvWzP/qw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 679D860703;
	Thu, 24 Dec 2026 23:14:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A3C7F330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:14:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 955E580E1C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:14:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sw5Tyi6FLoEB for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 23:14:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3A18680DE1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.164
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.164;
 helo=smtpdh20-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=N5QDIv+w
Received: from smtpdh20-1.aruba.it (smtpdh20-1.aruba.it [62.149.155.164])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3A18680DE1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:14:45 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gs1Dx2JX43CCZgs1DxawmX; Fri, 25 Dec 2026 00:14:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798154083; bh=nMVKZE7naJ67O3u0BAesPecJErCjcTiyw51qdq+DrLk=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=N5QDIv+wJrtkNfoQcstxLAdWFna6AyBjEqVGOtBZSvMbNBsOydD17pHncbaH5xPVU
 2VfXipluLdV2RIqLfZA9ZC2nS7gH6dZHsKva4hQQwEe46rfdSjB1Ex7x+pFfxqMukh
 MT+DCGAlBvO/nI/pLZBJUWfhFvTwuwphR7BAMAi9sZLOn7IuTGs5D/Z066NOc0n+Ah
 EFjI0wGKoelLdOwsi2ea+/Jr/cst9NqoUXq8ZALoamtR3XuasnqzfAsvCKBgQswLqX
 u+msCUPmtmM7rhX5PkN2l0CfCOOqNP277epXdF1HXE5fNrKjnzo6qMrIReycyFXZaP
 wcSco17yEqnvw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Waldemar Brodkorb <wbx@openadk.org>
Cc: buildroot@buildroot.org
In-Reply-To: <ZsbXKHaE9TKpZjJz@waldemar-brodkorb.de>
References: <ZsbXKHaE9TKpZjJz@waldemar-brodkorb.de>
Date: Fri, 25 Dec 2026 00:14:43 +0100
Message-ID: <20261224231443.3081033-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGxE1oKwKGymgTPFvZC7ekU3mAViQL2qr0c0CUcac+uFGf/j3nItWeUgGQD+PXX3wpv5PFmWunF4WCwB7GIUNStOIit8DqxlQg9wXke0hIO+QusUl+gV
 7jfgoEJLgtABXDW1aNWI7JOHgVcN4cCzelYcr/RLjO/yjiY7GCDQLAdz6EvsLscYoOcOtlQVcb3FyuPA8UgCM5RHy/vjy5cQmhKxkjNSvsmJLUmBRB9mNtMY
 zx5VmN1rwpSsmwoheCh3Bw==
Subject: Re: [Buildroot] [PATCH v2] package/libsepol: fix reallocarray
 detection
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

Hello Waldemar,

> It is hard to tell if it is a new feature of gcc or binutils
> or even an architecture specific bug.

It is a bug in GNU ld, specific to Xtensa. While linking, it reads the
.xt.lit section back from the output file, and /dev/null returns nothing.
The code is elf_xtensa_combine_prop_entries() in bfd/elf32-xtensa.c.

ld 2.47 and current binutils master still fail. With that step skipped for
/dev/null, 2.47 links fine, so gcc is not involved.

Your SELinux pull request was closed as obsoleted by fixes to ld, but that
is not true for Xtensa.

I reported it to binutils:
https://sourceware.org/bugzilla/show_bug.cgi?id=35219

Until that is fixed we still need a workaround in Buildroot. I sent a v3 of
your patch, rebased on libsepol 3.10, with you still as the author. It links
the check to a temporary file:
https://patchwork.buildroot.org/patch/5161/

Best regards
--
Giulio Benetti
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
