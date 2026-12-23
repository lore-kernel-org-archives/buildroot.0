Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61BD606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PIugd5hk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Wegbktjg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C143340B2A;
	Wed, 23 Dec 2026 08:55:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZCpXCmvL4pTM; Wed, 23 Dec 2026 08:55:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F181440B02
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016110;
	b=LuVE/c+oZLlXVACXgX+FSVy1nRGVNyesJjl6GcBngqdlJIUzSbz8lBab4/tMb7lHU/PG
	 zhEVKYbOGQKyMXSDTZrTEIwCtZtYlLdT9CeC0+25Dnls54OnMnizcIRJ7HA2x3ribl6yI
	 XYUDuNyMjbJq/WH2iVz6a3SNUBRvxudU5PeMRzMOHq/xLlahr6TzHE4NoYuUVeJiXsj4h
	 8/irQMF5gcyMMofXi0HGmZGhDFlnZx+nBPA3ii4cgfoBirWEIurjWuovWEs+Ac/Yr2Uev
	 QGMKde8OZ5Gr+3hnafBabwFx2lmgdzwVSCLpxYy4dCdK/T/QvuL99jAKU4C5cUHbB8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016110;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9gq6JCqNR1QeSdcXPoFRq1Fka9k0rT2ca7rAsdqYnRU=;
	b=HLWS+4nKXUTsewE1XCATMYVe0XkN9Ahh4jfa8OveGYgctMQ0/o+k+gXuCDyMpoglWPza
	 aJCx5eqMnfc1uR/oPNcH0dK/aaY9amU6XlY0EhZwcOStHgb/H0Hup9fnHUeWCjOrC2h8C
	 Px8nMZ4mCiN4/4dRlEKuSTsg17rPQ36d9iRQ5Ssj02tpQmiPT35/dbVLqIqg18fDIDCDn
	 A0IlFitAaPcdgq9Rr6egWKXdYjV59YTeir35+uaSQQKG6NDaKcsqA7TW46raxqZgYTGg/
	 r+xf4MPIip6TSu++bup0OLie4UgfTq6AKjH33afRqrlcUqAunKx3KcrsH1BvJHWNPRQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016110;
	bh=9gq6JCqNR1QeSdcXPoFRq1Fka9k0rT2ca7rAsdqYnRU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PIugd5hkbUvC40d2PoY6ialCoCWXE9MjZ6fNZ5AsTLwplO7WIU+8102ZdwMZ8nrcP
	 Kedjq7E61rejYbKRUhy7Rj+UdHYbrXzqMMYfx3T3Wjf02bmfUpu+3aXaOr7sTeDRo8
	 DUgPE0niNMYwRT3B+u6CFGHA7YsQQc9ZMX0KW0Zd4qSXCNvf8r0D4zTDj2zRTy+6BU
	 rkT7k0Tfl7c5cNpocjh3JBT+t+KB0xuoCbgIpsgnwW9HvshLNOJ7D4GMPvUfrTM3eH
	 gxe6X7V0yp++kiX6GuPWD4O/8q5c3UvHpFPOYbtH4JL+U4GpgtqgQGccbx9fQQIjZl
	 TSf9Fu+4sZbgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F181440B02;
	Wed, 23 Dec 2026 08:55:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3CD7922B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 226DA402C3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dYHUEgxRYaFc for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:55:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 40188402BE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Wegbktjg
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 40188402BE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:07 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI7mx4WXD6VShgI7mxh844; Wed, 23 Dec 2026 09:55:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016106; bh=4uhxjMEYtQlURfFXxTj2/PF/czgwTssaLS0kDlFdDTs=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Wegbktjgo4Cjieanu72UoeDWLKWqXBnXXKTC+ouLWItXJAgLv+VusTCiV9CnzgzMe
 aEqAEQXuwU6DUdB0tHy3hlqkAX1b6j6YjNnh94sfR2Nuvar/5rFCqc6BQCXzq8TLgm
 7bbeFylin5x+eYSjB9goBnnalBEapamnJs3wR4EV142QKSdKwEn7LpIgOALCCex5Dk
 Uptz5PNf9dAruHCCU+v/lDquZqzNX+AaBiLMuP90e1+DEWd1c9SGM/ZVqkEp/7QfVV
 SPUHtd1C6v5KWEuh1Tq9g7vFkQMNegqG2pZhKx0PmPmPfsbN9qz0ierX/gEAHpBL4W
 Ho2B5zCGvNSCA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: bernd@kuhls.net
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:55:06 +0100
Message-ID: <179801602206.3730859.5469468780231014569@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260530110353.615220-1-bernd@kuhls.net>
References: <20260530110353.615220-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfK3LcqtBGVlzbCAyK+7/zN6EMrUmJbs07tWt2wYuYb9uEMZXHnFb/sJ1QVf5n5bOLIrVnSASCPwVh6bzUhGoKYiI3YzbFZE4O1zrqGQWhH7uysUsOeT9
 Wxt97+jryP2WIdpKolRr4wRvz7nsyVtoL5RrmnQmjaixyBorRLp9C+iiuShrJ5G9vLmlTdaXZYUfKI3gaRpNhy8/nPMKuBTik/HIHJ3TGytempFKGI3uyklF
 3MIEVOJ9ZT7wawFZSzr9Tg==
Subject: Re: [Buildroot] [PATCH/next v3 1/1] package/rtptools: bump version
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

Hi Bernd,

> +define RTPTOOLS_CONFIGURE_LOCAL

On ARMv7 glibc, make -C failed with "Makefile.local:2: *** missing
separator". Line 35 of configure uses a nested make to capture CC. The
directory messages ended up in the CC assignment, leaving the compiler
path alone on line 2. Passing --no-print-directory to the outer make let
the build complete. Please set CC explicitly from $(TARGET_CC) in
configure.local and preserve the target compiler and linker flags too.

> +	echo 'PREFIX="$(TARGET_DIR)"'; \

I found the installed programs under /bin and the manual pages under
/man/man1. The install rules use BINDIR and MANDIR directly. Please set
those under $(TARGET_DIR)/usr/bin and $(TARGET_DIR)/usr/share/man in
configure.local.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
