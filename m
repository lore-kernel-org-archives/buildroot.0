Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3F6606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=m9Gzl9ws;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NNYFKzIL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F5B240CAA;
	Thu, 24 Dec 2026 07:41:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YdpEoXwbiZl1; Thu, 24 Dec 2026 07:41:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 729A640CB2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098113;
	b=ajHSbeontIF9LOrOCYUsbYENZGQ7BZD/Pzo+kiJRDZ3VnDfOFwZTtWv+AuDlL95CT17c
	 SmBUdxQ/3YS0Eq06aYT+PAKTHnnqQUfaL/YqP+/zUqjfko6G1f7mnQzbLGFiLQlK+GiKj
	 4KaZv9frLGYMOx4V4pJ54uSiQtK0OUUa58fmDSqj6gB7CdwqTqh/7tS6HUwZ+CVZwbQUV
	 ap87CWUUbss9km+VaQxpIxuoIaItR99mHozpKj9tlfAKnFDWDoJuQCHeMtImKOrWrVeI3
	 CufRY+SxjT0m870/x8v2qm1/cmkMm2lJqi04/d+5sfJRcvLsoXYJGuVytsl2vggeHFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098113;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=grJUykg2UgGzDUO7/qQiVPc3KsTyhSEwpiaJDlmKdTE=;
	b=rUa9j8gOYtR3LsaQNUmJDTwNfTrCkoOD4qpjgQnduinXBlGtt/58lZg8M90lpQm49OiR
	 pA9nPCPrlWc9nTdwi58FaD2BxcME0o6LYutu0hxEUo0C6QsQCgEsPeBkPmYbWnoL3MoHv
	 h97FZHkCNb/i8F3Wp07WvihNkl6VWDpkviWh3GuQujVtcJBIzyaMZQKWYcKleBR7ooDpm
	 5SYAEG16aZo6t8/Cp2r5RsonVSv8h24wguWYir/NdbK7Bar8rEhb9Zon1kvBJrj/4zsEz
	 ZseS6sCdyzbIId7WduoyH9nm975gHBAIHSgYnj6PPDNY+Gyrdh54pM2ODJWyO87jGXQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NNYFKzIL;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098113;
	bh=grJUykg2UgGzDUO7/qQiVPc3KsTyhSEwpiaJDlmKdTE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m9Gzl9wsJOTwSTD1FsB9FzQMCW3ZQeVmdvH6KEt2M4EY0TwrDT1absaEGrYLWO5tD
	 4Ft5Mlw5GVKRgL1UPW5PgxXkvdE01khzeiwwseraAFH7SWeF06P0x7QaTW7ZnGUvZy
	 jhtEEdTXVcfH71FCptjNAid2Bxg3JhxNJlpPH0W0H1FgZ/hk4PsPPXKaakjMlyHGKs
	 QCuBUUxq3aEAyWKqJJOKTxH16sp6HQcoYPPYMmnbZngns9+QVDqI+NgZqJaeq3rfFv
	 K2LKr0XIN5BFcr5OkZM4KvjG8Tz1ZJyppVpGPvBRmMwtF/dJWGAFaaC5FPgYRaqu7r
	 H6OaqjGqaMBxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 729A640CB2;
	Thu, 24 Dec 2026 07:41:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2450FDA4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:41:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 166C940C0C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:41:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XooG1vptdskA for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:41:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 66A2440C2C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=NNYFKzIL
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 66A2440C2C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:41:43 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdSHxFNVt6VShgdSHxmTK4; Thu, 24 Dec 2026 08:41:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098101; bh=7AHmz+mODGwVkBKXQaSf12TnFtPwPq6f/6f+ZcyLI1I=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=NNYFKzIL18OXlk3sw0DjoNdeebWx1v5oXmWvlmuCkyQDbeOa88c0N8V5tWGm/IEuY
 5Of7oGbFiqzxmtePhppCSHGK+6Xp3KK37M3ZaIBWzbgn+sTuVA55TM3ox1MhRBr/Qm
 DmzLuR2G+77mf8V7tGrhKbV7A4UkywDijVamcmqTXgT0gjSMJhaUQpv/V+V+MAwzFk
 FIjro5TBPo6exryBu3ZgLFNtGtd5CLbw1mSSdT7EmpWU0SYHl/kyUoaEjALElNplHr
 1DVqL4/sO0m1B9Qo3OlD2klNMJqwH/0tzcK5ZK7agEDclmnGHDyrz7gFFRpOg+3pKd
 SWcbcBvOyKmcA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Colin Foster <colin.foster@in-advantage.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20230526175506.1071354-2-colin.foster@in-advantage.com>
References: <20230526175506.1071354-1-colin.foster@in-advantage.com>
 <20230526175506.1071354-2-colin.foster@in-advantage.com>
Message-ID: <179809810181.598798.12137038549768140176@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:41:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIAXGsCZFdTR8mBlgqx7nLFHDHPtiYr2nOgD/vunoB+9tfqtWFCYI2GAbOIAiyrgq43yvanS+KhkaT7YxkKxoW8ngINXwwg+eNj+GHCcyJzrytIZe34m
 JFEd/37gF+quvlfa8CCNGo1urnO3bV0rZF2bjEnWdfNkB2Dkd1YP2yTWSdllG/cCkJ1qYOMo9c1Kf8EUqCqhdIZWKKBvTOnGBij3hJJIWh226ruD/733HEyl
 NGA8LUApyCTu5Q2n8RtpuNDJrrwWcX99aHruhyRebCXjwlexOwKmAjfnC6t5nC+J
Subject: Re: [Buildroot] [v2 1/2] package/bootpc: new package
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

Hi Colin,

> +sha256  b3ec94a1881f5dc4f7ad7832448bc5bd028bb413eac7032b481f2d8713910ba8  bootpc-80c0811dc69f9f3923661be4f9f9c09a44313f62-br1.tar.gz

On master the download step looked for a -git4.tar.gz archive. The
submitted -br1.tar.gz entry does not match. I got SHA-256
9b8099de92c5922c9eb24e55054b598379226eeb46eebca36f629835db9b831b for the
current archive. Please regenerate and verify the hash.

After updating it locally, the x86-64 glibc build failed at main.c:66
with an implicit declaration of strlen. Adding <string.h> let me build
and install bootpc-bin with 2/2.

> +BOOTPC_LICENSE_FILES = LICENSE NOTICE

bootpc-legal-info then failed on LICENSE. The archive and your hash file
both use LICENCE. Please fix the spelling here.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
