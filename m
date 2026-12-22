Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0936B606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SFQj2zlv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NCPdxtRG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DC11580F20;
	Tue, 22 Dec 2026 18:38:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p19OvtarJJLf; Tue, 22 Dec 2026 18:38:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2586780E7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964713;
	b=qrDdJzNbCotSzzrUw3yRDZ3zZLo+bQ59m198JqV0/y8QJIud3YbRTvNbyUkZ+EApPh5X
	 P2y5sRGPc3tFwjkSzocS49Y5/cVkxhR6bemPyXRK+IifCOfSKkBdfm2GJRkLzxpLccyZl
	 cpA5QVUwevkzRNwQsrrSST6khYE03/qftOQK/Mt3Q8YspkWv3SuSzNHZ0YtH2YVcab8sk
	 Mg18odpAg42I2G2HaF3lWpzbf6Ar6vrbEWhBSvCZF/eIj3iAU+18HOxBRdE9FwZmSUdKM
	 ToYps4XOscb6aoI6mDk+E7+hR38DiVEyl+Km/bn0BUkZxGd3dblazuJCH9ao6qGI8fg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964713;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=wqDgVm6S9xGlujRG2nxU9rWJLrD7N/jAFLinNMunXfI=;
	b=rd8ssVOR9iHQrsW6mDxVCuatd4a5jDGTsHXpEKoA/L+LsBZX8kbKFV2g+sjldnt67BFL
	 kmXXRxXGSj9jWXtki6SwX9cC6pOXicZVlSqK1bGmUSeETFAXZip+Sd/cDMEg0DdxS+hwY
	 FYa7vzBUqAanEsjmGj5i7xqcsoNvTsD8P0hSD03nnJ6G2Ah2RL68rXGVANnddFNSur64m
	 9/F0s8dDuPqtf0pEc0VYC+fqQFbTCGe+kDj4QlNK065jPiJO/PSWxnOmmzxN1mWPJqVSA
	 3qPN5DUcKxDoYAGYRJXftAGWvL8ALKejmJWFD5W+ovn9sMO4ELuYzNjEtBkzme71z3g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964713;
	bh=wqDgVm6S9xGlujRG2nxU9rWJLrD7N/jAFLinNMunXfI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SFQj2zlvTSmpIjPbHFEZ5CUQrx+qQbQo0tUoadGLuXJKq0G07kBHhWJYaL2z07Y/v
	 GJonFThPCTm6UIREOYSkdcchBXkX4Yvj+TZG1L1vESF6u7G7pg595AH1a2KXYOwg7R
	 Zq4JJwkT7FWBK3bS6W7tgd6a5P/qdgSsU9GqngaU+ckxOjLGc/IxS1aFzgyLKFpjbj
	 sRfBSvPo2FYP7/Fsn2QKlhJSsGUwZjTBbbcNFghVFm0mNROyHUBd+Z/76UmuSqYfvR
	 hGmU1IYfsb4+Ph/p4DGXPgS4DYB1qf2T8luBM3DMLDRdWL2yBrkmRbgwgWpehs02xc
	 wEJ2JtVGu5S/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2586780E7D;
	Tue, 22 Dec 2026 18:38:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 32A3935E
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 24D8760A8A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RxAqAFak-HQN for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:38:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2135460A81
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=NCPdxtRG
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2135460A81
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:25 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4kjxAVX483fQg4kjxTWxS; Tue, 22 Dec 2026 19:38:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964705; bh=tOnfCJKghRQi2Hyqh7LcIg5xgb5EWEnGgb7vuSi/XCE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=NCPdxtRGbCBQY57e8lTGAhseTpchCEurPY4C7HghmS4PJ8ZLFLEiNg62Pq2kpCsve
 Ql7V6PQJtQuAG5TkyJkdnJl1e4TV7CSCZyo/1GP+SGV4UVkkAjL/wqS9qjJLes8Wya
 ZiT0RDXxGCsh9M/oBn3otXjPgNHHEOBZJfUzOXSdp9EQVjMXD0SHA1Y0MPoGfhiKWT
 cl+4NZ44NkWigr0pUVkHnhqt7G0APrV6sJycFz78jkDsqkq9UxpWUcjCvCvjaNkjEA
 WlddManl8tqdrG0qxDqp3++DqtGHEsh5AkntOa4BtrtIoDgUDZoIb4FupxfeUenFJr
 xfg5hYCNc9xjQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: chakrabortyshubham66@gmail.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:38:25 +0100
Message-ID: <179796467208.2252777.10591888849677134863@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260219165039.546136-1-chakrabortyshubham66@gmail.com>
References: <20260219165039.546136-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIgWj182ext0TWamVzo9XmPwNP9m4bza+9uPFcr+fb7wxarPy1KlfhhLpIl5yka+xYd83cwTo2UxeJai5dbhE0L8Egw0JPFLxOD2CFvV+oiDHtuiMbJu
 jwXtnvVGP+bPROfWtrj9mET/i6MI2tDSxh9cco9QDDJu+a7032ymCPGJ2940dVD5A/Ka7eCUzqQFZ+zjQ5PjxNaQLDYP1rvgN0MSHpA4H1BHR3UlML5MZ3BZ
 ULC7WPmU6k6WUKMJe6lbeXlmUmJ7tKEGzkzf6Q1R94U=
Subject: Re: [Buildroot] [PATCH v2] package/obstack-standalone: new package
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

> +N:	Shubham Chakraborty <chakrabortyshubham66@gmail.com>
> +F:	package/obstack-standalone/

You already have an entry in DEVELOPERS on master. Could you add the
path there? I merged it locally for testing.

> +	source "package/obstack-standalone/Config.in"

utils/check-package flags the order here. Please move this entry between
neon-2-sse and openblas.

> +# obstack.c and obstack.h are taken from gcc libiberty (GPL-2.0+).
> +# The COPYING file in the repository root is GPL-2.0+.
> +OBSTACK_STANDALONE_LICENSE = GPL-2.0+
> +OBSTACK_STANDALONE_LICENSE_FILES = COPYING

I built 1.2.3 on x86-64 musl and ARMv5 uClibc. The headers in obstack.c
and obstack.h both identify the files as part of the GNU C Library and
specify LGPL-2.1-or-later. The top-level COPYING does say
GPL-2.0-or-later.

Please reconcile these notices with the code actually installed, correct
the libiberty comment and include the relevant source notices in the
license files and hashes.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
