Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8D2606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rGWfzmRe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=do/JRUkC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 37C7160664;
	Sat, 26 Dec 2026 15:47:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SU7jJjkkTjZb; Sat, 26 Dec 2026 15:47:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 757F460644
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798300051;
	b=a/QuZvG0UMeVepp4ff7zFrZhAWQis64ybqOX6rPX8+ZQ6fuZqKw1EB8qf1NeOeyhAaLf
	 v4A70Pgqk7RjGn6uMUgLU0LgaDPjVVlHGT0yOUMbO35lsUPU3ieHnqCL6ECYjF1OGCTIh
	 +xtc6EiYaZ3ZarrEkKLwiG4MzulRoINdMxAU16eYCjU9x6TZOgn8HZ5/Fi/wCC5JlGjlz
	 IpEutbvSpI3XMt2vHZlf/Offh4XFtG116Fr3isFDgMas2MxL5R0xHuUiQKWExHcptXU3J
	 tIGY10CZ9UO20g1+YfiN7lNZMfEu9C8TvyY/1m2tfTVoue1dusyv6qrzzkuIGleCy9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798300051;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=5q9sMyAlzViX1MepaI1eL1ZsVEY4/jd9h6HZONM995k=;
	b=PWPdCEoSeS5kHSFr6A/dWvCv5rH4bSTR0RStG1TnB/iYsrL+6JIcrrAuKbF8XTDJrtuH
	 MeAWJLHJOBUTUz8nW+sIXJVZEIw5xjufbHsRQkhTIiYkm+IPiOOCzBjStFUKd4/JWn8BW
	 SHB0DtAB2c4TNASQXW5HizB6ibOIPguUGHl+YrRxyYTZ/u7fqMvciSq1N1H/K1SbcqljD
	 cDhoeUBu+c4pmHS9rn+lFZk02XU7Dgi7H5XS80mJ35yBNgZFUGWKN+0H+HEjrX3ij/TmW
	 A1p54sJC3vB2l3oQ5IY2sernLWctpWtf90vuCc5kdigxk6ToF6K2/s3OQumLLLhkdxw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798300051;
	bh=5q9sMyAlzViX1MepaI1eL1ZsVEY4/jd9h6HZONM995k=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rGWfzmReMvFVVYC6Rbd3DIJI+GQr3uuRcL7PAWB8jA90y4Z3GJ3OtvCCbu9RLVZBF
	 rNUFy47rUOto9dRjSFjW/Exf9YGne42ZZDTX5mqkS7gezxD9cmTW3ZiJG4uw5XPSGO
	 JOGVYmibhxCYJJjNzGYQlnKiJdI7+FOMfEax+OktoaQ7WdWDBXnJLhum4jHTPVxdA8
	 Rv0XDnU537e5pN99mz7QpntJKu8yR1vhZCp7yEvfaGEf4iT+bbvmUhYbY8ZkTJqW9C
	 +C64x89N6pUbXZYEh4pfOvKoWmleJNVXPQwdxEx4ATF62y9nsgbeOWCAFAFXselvhG
	 h4XMGAAwf3U7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 757F460644;
	Sat, 26 Dec 2026 15:47:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 461E875
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3811840082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wooTexUiYprE for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:47:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 595F6400BC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=do/JRUkC
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 595F6400BC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:29 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTzUx8Dcuct6mhTzUxIaEf; Sat, 26 Dec 2026 16:47:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798300049; bh=jORaTrM7bDL1MMr726rUgJsdXY2EOtnGtknuUZ+28t4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=do/JRUkCkkwDAxjVxWcXI/CuZO945IibSV/2P6ErYko6XAsv6gP+SY+/MxvWeuKky
 gKCo5UGcJMHG0xsAI67zNBwBJ0f9OkLrb3CnTsvP82EyD0RAjC2EWl7SPIS9lElqwP
 nS2UrYe0Fy3IquCUeBHlaP+OkdG6mML+VgfmnOJHrTd8r8/WWOOBnRlOpR3oQjRBG0
 k9ejOYQ9QKIFaRrrPLSJlRojmX0glMyXcmc9xwlzqx3tjhJP+2InIEdHkddiafOWIs
 OpOsyHJJLvv6XXjDYTcGtyvS1yhhZf70wSuoRL6O+tLxtpjovOAzt4rZ/8sr7vtQiQ
 TyD65DeImtAWA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: michael@amarulasolutions.com
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com,
 thomas.petazzoni@bootlin.com
In-Reply-To: <20261225173408.3993363-5-michael@amarulasolutions.com>
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
 <20261225173408.3993363-5-michael@amarulasolutions.com>
Date: Sat, 26 Dec 2026 16:47:28 +0100
Message-ID: <179830004890.3125045.10960347100216496406@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEg3SwzWpSuhdsN0bqX6thdHw019Lw1+E3fsyJ6/lqr+EW70/Vx7vqdWajbIdujLt1y7ui6FUf+GXekJDzT6Rxhv2t3EsserernmgGaXBOEWRjZhvheJ
 e7XuklVNxudSsbD3C7p3K9LhFtdXI0Xnak16ZZ74Qhmk/EOQ0pBJm8aI9sjiAsjuPlj4Wy+3RGFavcpWERhPqrYkfij3wRHfDsHC3WrjmDf8qcxhVcajlbFj
 OWqfPEb/gxayAG9Dvq4HHV62O9TOvsLnNfV3txgToNDvGcE4LvezmkHfk7mx4c8OtzZNHywkqWb3dMlctiinyHjKHhzk30vdnFeHMg9/EzMpuL0blzEjLnAW
 cvwvGlovu5s2lWXuXCuIocSVh50wQQ==
Subject: Re: [Buildroot] [PATCH 04/22] sstate-cache: add artifact relocation
 helper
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

Hi Michael,

> +    magic=$(LC_ALL=C head -c4 -- "$1" 2>/dev/null || true)

I got 3132 warnings about ignored null bytes during a warm zlib build
with per-package directories. The toolchain restore scans binary
files too. Bash drops NULs in command substitutions.

I'd use the Bash builtin here. A NUL before the fourth byte ends
the read early and the magic comparison fails as intended.

    LC_ALL=C IFS= read -r -d '' -n 4 magic < "$1" || return 1

I tried this with /bin/bash, a four-byte ELF header, a short header,
a NUL-prefixed file and plain text. The results agreed with the
original and the warning disappeared in that fixture.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
