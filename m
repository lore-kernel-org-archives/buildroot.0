Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64AC4606A327
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 13:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eQVZ6c7c
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 113C140B2E;
	Tue, 15 Dec 2026 13:53:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TVxt-vO9_jPM; Tue, 15 Dec 2026 13:53:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8A59E40AAD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797342784;
	b=Gz8ezQKJuAnmySYe88bvZuyekLn2K1aXigXTnJNEeV8LUVRGYm9b8PPwPfW4QOC0vvmi
	 zAbdXMfIWil8komAppxtLEpFTADVszZ7HMvkwqer4dV8wdU3FYQCjiIT6rcKF5HEgRmH/
	 Cig3oLjVsaHqdzOcJRq/VyKtusRXM6TRzH3xP1GdZDMgXZvF+A5uDB+A0JFuY9y1kCvFd
	 RpETgiYv21iMbv7Q0q0J8r22tEQigYQd0eQZeWj68w4iCUuIF7DdKisMYOvjK/Jsog0WN
	 9yaKp5Mx8xRD7wFItl36xs6bs9ZoDMLyk6Tnuvo2opoEVL8kLLeOedE5kOuYrDjqI7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797342784;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=3/gxkLhTzaE/ZTj6V5hy5D8tRZhvSQCBZxDukgfPWic=;
	b=X3Q4T3D78hAksDbdODEY8J7Wls6qFtr8AVsU1a0iD9jPzK/innQbCsoyobWOYLqOLZU/
	 llGADn9imP/qRwyiAOb11Rac39BQ11fluVNHmYfgchl+x+G3fXK9L1P3Jf565cXcXvzF0
	 pPQUG4KYzbGZ0nPRp4uxA7RWA9BvsNTfFoQBG+bUdjDqR61ForNgELtgQHvtpnRNJwu+l
	 N6l/h7iolee/N1zkErbomJZJVDsBW1953RY4GGRjujZs2mH3el/zr+EhKxpaTgiguZugc
	 nXkaN9eum5BZ2tOHARWP/t/MTdYCnSCoNRqUd4eWgTe1gMeJKcIYqp+ln1/BhmBnmCA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797342784;
	bh=3/gxkLhTzaE/ZTj6V5hy5D8tRZhvSQCBZxDukgfPWic=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=eQVZ6c7cyD7XjNcD4ahCNfhLXwsRM/MlDcdLPtQH/Yhixgs7llsLDXwK/dmiPHIeF
	 0XILd1X6JozHVyuNn9u1OrKghsDplMhIoM5ofqHN13gcKaYBoQgpAp/g6w4sZ68SRc
	 T+xgoJBhDwWDqjuCni89AXV4trlpfVGC/v5PdYjBTrFnHSsKwxH6c1A47zIrOsZs5P
	 /q5ipEnEHV1uUinb2Z9n+0MFi0DGR1T4giJhrgngNXZVjZA2IMqtftLD9LgI2AyOB4
	 dmEE1YFgG3FTCC9N2hEGZ/DtkxWTW29isrZl3aMt5iHQQEcrszAhcsuBoiLiRM+7yR
	 zhg3aday1fzeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8A59E40AAD;
	Tue, 15 Dec 2026 13:53:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C201F3
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 13:53:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9975080DC2
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 13:53:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ij5yocJYAbeg for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 13:53:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5B16080CA9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5B16080CA9
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 13:53:00 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797342778; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:q5JMibZXDH07UvaJJFlgqOQtWsYD
 H+amkkEj+Fh7To1gatfp55Obzq4b7jFDE3maoMATHWW452Y7WAaCMoXq563ht6UJOvpbEfzZtXT
 PeJLWXpyDVIMVm9ByxqTu+aCPGQqshfprtidPUexsSmnQgMveIH7jVM0no6E/1z6DFAqtzdFgcI
 lPhhCJ1areTsxsZpYVfFEMUN38E5cQD4+3ODrsBgTkcqOx0i+ob3LnvtVd+8b9Ih33/8nQBuuqV
 aMcFv3m1G17IXzWzS6qsdAEjRos5px4egmzWBelAk2MOyb3jYXVByMYAdO3gSYxPb/9a8axsSbo
 Oer3plH69YYrCw==;
Message-Instance: m=1; h=sha256: cZLxNfb6QSInzY0ZNYTSWZmnaJmkbHO4HZMvZ6p+pXA=:
 02Y/iMzet+39UrlP5y5062MtTaLv2n8/JXzsxEAOFM0=, sha512:
 Ldwz/qUiLbjLl9MXlg1VT/fUQ2qpGzvG2BqZIY+AGlFj++Je4b4+RDWKZCAS4s6umtMUMOUfWiNgbFyFA3xppQ==:
 RbdafL3ItnxjTCG6nkeTkHuaKsf8I1HQxUDtU1Cf1zQzDCTdBzskGj6lNj/zYv3Eky72u7cP3kvc8e5qxfQqaw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MAwXh-1xWdSV06Cf-00BLcT; Tue, 15
 Dec 2026 14:52:58 +0100
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>, Fiona Klute <fiona.klute@gmx.de>
Date: Tue, 15 Dec 2026 14:52:45 +0100
Message-ID: <20261215135247.1198535-2-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215135247.1198535-1-fiona.klute@gmx.de>
References: <20261215135247.1198535-1-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:24o76u3dXs0lvppJ2jW/P61u+q4DpJz/bWGXfO6wTfqfn7UOqUY
 DJFy10drZXX+HafSdEowJdjF75pNUYXpWQ9/skI43SbitZdik2kKbSkulVT+klfbzJGg+0X
 18VVDW6tLPhM4yvCBcE9MdrXenhqL2J+9Cl4T5Kh4ig4iPrSMtIarw0P5qpGjsmqx5cAO++
 AJu7S1sJG4u0LYcXcXMug==
UI-OutboundReport: notjunk:1;M01:P0:JwAu+62BHp4=;AWq3FFJGsVLMMU5xkspY4w8XhGB
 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
Subject: [Buildroot] [PATCH 1/3] Makefile: sort lines in sdk-relocs
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The order in which "grep -r" iterates over files is practically
random, so different builds will likely produce sdk-relocs files with
lines in different order, even if otherwise the same. Sort the lines
so the result is reproducible.

Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
---
 Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
diff --git a/Makefile b/Makefile
index 42ac31f07c..4a45cd2a2b 100644
--- a/Makefile
+++ b/Makefile
@@ -618,7 +618,7 @@ prepare-sdk: world
 				echo "$$FILE"; \
 			fi; \
 		done \
-	) | sed -e 's|^$(HOST_DIR)|.|g' > $(HOST_DIR)/share/buildroot/sdk-relocs
+	) | sed -e 's|^$(HOST_DIR)|.|g' | LC_ALL=C sort > $(HOST_DIR)/share/buildroot/sdk-relocs
 	echo $(HOST_DIR) > $(HOST_DIR)/share/buildroot/sdk-location
 
 BR2_SDK_PREFIX ?= $(GNU_TARGET_NAME)_sdk-buildroot
-- 
2.55.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
