Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A102606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 23:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cMH0qcPu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1F21640B23;
	Sat, 19 Dec 2026 23:51:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WTyCGblsQybN; Sat, 19 Dec 2026 23:51:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 03D4140B22
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797724284;
	b=sYyKIiRzp8k0qclz2Cntm7BEjauFGA9yonD57fGRVZ8311RaHQrcyifdhzF+P++hbanA
	 1H7BnTCYFqCPv8qgA6BIwYCUvJAgUH9XQAffOrDHxuXVI/eIG9bFc1Xas/P2XzzsAhp0G
	 N6XD5nRFiD8YTYI4FByefac8b1iLkgkFi+A8pegQXIlFi1Kj026JNCi0RYQc9J9vaAHJb
	 GuMY071Pyhwe6LTGHb9ZI6k0bz3/9LwwykzVUZyV+l8STKlqBuEAWaLrQSKcIT3RX4lkS
	 dbArxrf+bq1ag/6HwRGxriNO3O9w2G0nbKCJLZEtOWkhl3AUpbAFwi5UPnOTEtmjSpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797724284;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=uATjtE8OFa0k1OwPa8e+1MXzS9UIpH4D3Uaks5HOn68=;
	b=tWwLra1zLDzsVAYEI13Ir4Jj/dO587IBK6DJAAIBIa2qu8ptdk5Y/PxNGSjdCG9nF5Eb
	 suy5f5eJoEL8jmjo/xgD3gf3YuGqj9yK6/MTROPmt1Z1addyi0x4CY1Y3KwH1TeDDy/jF
	 Hb3YfgExth8QTS3X694nAjck/e36zJIWoEFcD0yQ7SGFE4O+A/v0RyYg3wVjlExaXmZBU
	 Qkmz5ffUMzBCl+sAiV8ETZt56X0pSNUWwXVN0+IyHWwzIZXldJen1ftF8G/k5ygl+qUa/
	 qW3Axw6phjukJmS+q9JZinLyyfjK5CdWcFWdoCobTheKcWspuAQ+ZS3sMqBKWi6JQvQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797724284;
	bh=uATjtE8OFa0k1OwPa8e+1MXzS9UIpH4D3Uaks5HOn68=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cMH0qcPuki/WpqCe+Mzr8s+5UmkQtPMS/sumeZCFAni4hmCxWwS43rcFbYQ3Cm6sL
	 g86+4zSr5H/NR12BydHSBRYF1ixypQO/Qul2SoRqHpTuXI3XEboPMjihhaW+IbDAx/
	 f5YRorItj9e+nQznTtFSkivG62eK8omHX7d0hOsd6Cfa1OBW79yQTvet9c259e+44D
	 aCNS51KgYMavYFdSsUtHtHtvmMNFLnEvVsmWSmf2rfUqkocU3XbupdAwLQ8iPfbF+P
	 CWiwrHeWqzkou4jopBGtyG/mwJU/ycsaWRSHnj92kYaidNWoKXu+FvRNC/mjI7MjaM
	 RjdpeQOBmtgDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 03D4140B22;
	Sat, 19 Dec 2026 23:51:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CE8881A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 23:51:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B48A640B22
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 23:51:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i478e4Wlpx9q for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 23:51:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0269D40AA4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0269D40AA4
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 23:51:21 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 109E82C84E33;
 Sun, 20 Dec 2026 00:51:19 +0100 (CET)
To: buildroot@buildroot.org,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: Francois Perrad <francois.perrad.86@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Sun, 20 Dec 2026 00:51:13 +0100
Message-ID: <20261219235114.235881-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214122633.2293302-1-chakrabortyshubham66@gmail.com>
References: <20261214122633.2293302-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 0/4] package/tcl: followup cleanups and
 system libtommath
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 13:26, Shubham Chakraborty wrote:
> Follow-up patches for Marcus's suggestions on the tcl 9.0.3 bump:
>
>  - Switched TCL_SITE to https://, matching package/tcllib.
>  - Added license.terms files for bundled packages to TCL_LICENSE_FILES
>    and tcl.hash, and added HOST_TCL_LICENSE_FILES without tdbc*.
>  - Added host-libtommath.
>  - Switched both target and host tcl to use system libtommath.
>
> Tested using:
>  utils/test-pkg -p tcl
>  (Result: 6 builds, 2 skipped, 0 build failed)
>
> Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
>
> Shubham Chakraborty (4):
>   package/tcl: use https for download URL
>   package/tcl: add license files for bundled packages
>   package/libtommath: add host package
>   package/tcl: use system libtommath
>
>  package/libtommath/libtommath.mk |  9 +++++++++
>  package/tcl/Config.in            |  1 +
>  package/tcl/tcl.hash             |  6 ++++++
>  package/tcl/tcl.mk               | 24 +++++++++++++++++++-----
>  4 files changed, 35 insertions(+), 5 deletions(-)

Series applied to master, thanks!

The only change I made was adding the libtommath license in the license
commit as it's still actually use for the build for it's private
headers.

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
