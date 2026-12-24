Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D2A606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ovTXbD8o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=JAHTOZe0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3504040CC9;
	Thu, 24 Dec 2026 07:41:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j008ZpOZ6N3p; Thu, 24 Dec 2026 07:41:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 18ED640CDC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098115;
	b=Xg+VwaIcOiYzt+O9PSZZzdQsH91AMssM+XuFfB3D92xmukfltu6EGj9v+RJGpxJu+FQF
	 KeVzexIVGgmcydWy9h7d/wgYu8LTqmPPo62hbDfOSMbckgHzFf3WYN5Lk+2eSnoazyQiE
	 PnGNFqMr0ShhebNaxoQFa9Y14spRN/qN95CsMOqtsfSTnYHqJLQLGMQTt9c5lPQM0D3rn
	 ej6Txf2eSdyCk3LxAtuBibCpQrBlvlTfMami9zqKKn49qzDlQ8naR8CmUW6DbhO5lbcCK
	 JQkFRrnWkHhsF0iXngQsQX3PGt+rkGcWsTw7CqRaU+Z9cC7FsEZsHCZX4FiZ1Zu+W5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098115;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=zQ6gLkQzhI7cR/nfOb1yd7Un0eCtO3ob1toxW4nNQqE=;
	b=n+gsMeGMXCwZQ+VfoQBOoD4oNh/kZhagRfIHEJiLsqEO35rc8WeAZdiMg4smVSq3P1/9
	 SxIfxKw7EKf8cshoATe1JZcRrkllaeruyW5LShy4+0PmU0Jo/cpa758pxrxXaj/dufhLf
	 o627mwIEyjU5AVcLxQoMSwZO9uyNcw7aLDJmbgASrDrVH3FHaEFB+q9pNkp4tSpDXK13D
	 euBnS7e6ZYPds4gb0CLL0tjgd28lWXX8+hLNGvOg5o7kWnOwYSfWQ7WDsfp8yjGEF6qay
	 HNYWoJ8JN7KyMX/Kvzs8hcaYL5wxjHYE6qibDsz9WOepKKwFd/jUyTis3iaROyGwCgg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098115;
	bh=zQ6gLkQzhI7cR/nfOb1yd7Un0eCtO3ob1toxW4nNQqE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ovTXbD8o6NK1ZesGW7YXTBYZ7GWzN+HGZhDtj9M7E5LPi3BPWBp+hQM9ECbIDV9SK
	 EOsEpQaXvajRTrQbbWPtzDCBZf2gDgL8PNGhVOPc6+2d9LebcjIqB2YkrzOn5Np3n1
	 hOVgN1ZOzG4XjYl40AlEBQX3GuMQRbKU4toWD5txdpHj9YP3O04iJ1YS2Rw2tDGDr2
	 qOoH0tgFR9eV3VVvb4Ug+ScLz3cBeNhA6rCQF/QafyghHbQTnPEOHXggIOZl3Rx7Pd
	 lmRPDTDtxGte1DNRx84+Ucnb9dH03NjHmNHGRuF2JSiKbVnJICPbrZVT7TRRIw9fMC
	 6AGB6J7xcVlaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 18ED640CDC;
	Thu, 24 Dec 2026 07:41:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3139ED35
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:41:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2355160B0C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:41:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gzjIUD1W_IXh for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:41:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 64562608E0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=JAHTOZe0
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 64562608E0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:41:43 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdSHxFNVt6VShgdSHxmTJk; Thu, 24 Dec 2026 08:41:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098101; bh=2v1Xlfq5wbo/+XQQHkGAzviKB85V0ersGoys+9Bmrug=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=JAHTOZe02EgKo0zeZph0omt5QITd3UoIPFehAvFMtBwBea6wsB8you+XYNWCOKQwX
 KbXLRdJOf6jAsDsGgF5By5h41Xnclmvj7hNFXUMuxS2A/c5No579EHLYdHS1IbpLmo
 vs4GXk8PvSvwBeBwqz9Pkimfa0Im3YV9LldcuXvUg6Z1Ec9I1MHIYXRn3UDaTs2RHt
 rm1gO+ISZYl/0zCGRaBou/lEvsbpWdi1nxF4oboWJgBJ90PIgSJmJR5yp315VBzmNb
 RjcAaE6zB82W+Eqn+hWKZm17OGX7r5QGiOCMNUs7Jj6abHinkM6etk5R8zAJIZU+2g
 Ay5NOFGCaVkuw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Ricardo Martincoski <ricardo.martincoski@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20230101233653.487175-28-ricardo.martincoski@gmail.com>
References: <20230101233653.487175-1-ricardo.martincoski@gmail.com>
 <20230101233653.487175-28-ricardo.martincoski@gmail.com>
Message-ID: <179809810113.598798.16381284905302427321@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:41:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIAXGsCZFdTR8mBlgqx7nLFHDHPtiYr2nOgD/vunoB+9tfqtWFCYI2GAbOIAiyrgq43yvanS+KhkaT7YxkKxoW8ngINXwwg+eNj+GHCcyJzrytIZe34m
 JFEd/37gF+quvlfa8CCNGo1urnO3bV0rZF2bjEnWdfNkB2Dkd1YP2yTWcJ/cw3nBBp7TEzMlNDwoJpv/FPkYclsTsaXxL2443K6tmCwpNvOnR7LFbwpZihw5
 6eYpATlmvmfLrtzbDDJ2XOteLXOhJpn3QA9pd3npbGphJazZXasfG7dwusqCPsOs
Subject: Re: [Buildroot] [PATCH 27/29] utils/check-package: warn about
 symbols not recognized by a package infra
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ricardo,

> +class TypoInVariableSuffix(_CheckFunction):

I rebased the checker and ran it together with DisabledInstall over
package/*/*.mk. All 219 warnings were from the suffix check. For
example, package/acl/acl.mk sets ACL_CPE_ID_VALID, which is a valid
infrastructure variable. Please refresh the supported suffixes and add a
regression test for CPE metadata before enabling the check tree-wide.

> +    return len(all_warnings)  # One or more warnings to count.

On master print_warnings returns two counts. I adapted this to preserve
the expected-failure handling and ran the checkpackagelib suite with
28/29 applied. All 414 tests passed. Please keep that interface when
rebasing.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
