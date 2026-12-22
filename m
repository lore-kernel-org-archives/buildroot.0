Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E35606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jxZV9AFL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=SAzN2+j2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 01EEA60A93;
	Tue, 22 Dec 2026 18:54:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MEPdsne05avx; Tue, 22 Dec 2026 18:54:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3093360AD7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965658;
	b=djbi/52aKPWV/dgS+7xpn1lqOM/XvigtDFRRYeKUKEox+iG0XaWT5iQFLeYZBISVoNUb
	 PT/nXR0oux88ZGNW9dHqmCIqVh2lDCZo9vT8KQAyfhX6K3PjsVadW4+58dylorI7ifwnX
	 A86cvvpd4yAYO2noBv+NpEl9lQR9OIrm8yDLjx3lVv6+iMlR5V7SvpPFBxsUzWzBALwEI
	 xNZmC22I9lg3q/aT4ek1QqVwL7TSD01Gdk1/tnwWuGm46nPGpq/ixZUNiFWovzPOyLAwq
	 QuqG8hjqeTKse952Zu54c+aP4AXMfAG1K86FFnXqd/Soo9z314g4fWUfcgQ+wpcCe8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965658;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ObAPEIeZQGCqAJgilOTDaO4PgHfoJ+EXZ+xy41MWAo4=;
	b=SleG1EmMHMdo9OOOVTItSRAQL2Zpiji92SC80TZRJYKSqbfOvvqnpsBcN0OyhJmw7u3w
	 sgnxRxNNRHRP0Qgkt8pUEiQIQOjo7yEHny2qnQJgZkpBVfmPa8W9z7QH/EiO8tQM6Rd8v
	 oxc+C/q5MjRclgTuTcPvPk6FfbAtFw1uTjfJkZLP4wmeWL/EOFnp7Jln98gLmJxTTv6yV
	 Rx76Zy4+lWPwAuOA0j6yzYebBlOnPPGwi/3hfOIhiXqaFgydSI2Oq3sPLaM92SniXrmjE
	 GOnKx7tm7EhWghUvGiCQHjWrSEe7oR0A+6JACfju0kPTUB1nR0M7Oz6Fge+jM3+4bSg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=SAzN2+j2;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965658;
	bh=ObAPEIeZQGCqAJgilOTDaO4PgHfoJ+EXZ+xy41MWAo4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jxZV9AFLMnpg8MNZAW5LgrLzjIUaRv0MlH+ZTuCmVKiuMbzwuTIYF00HJHBl3qBVQ
	 m+fGuLdhDsVPNrmlqRMmUo0V0KnDF1Cmso60giaAK+Bvx8YRBkIWLLeZaAGXo6pY6o
	 Oto95PY8CAYJRxt81OJGUTV4GCxITblCFs5i6iCcbVVmBY07cmLnmWnUSYPHekt2rg
	 4hEyqOjX9aJbmhkWf2Pkb5Piy062Rby7HYTqHl5wF7J1AIvHfXhDZvAYYF7u0TQzB3
	 AwfUWU5P0XABknqj2uKDtcavJb705PQgrX/gi9X9eYFGX/snhWLe5wGd0h+e7KRmPs
	 Pn1becDwT4GPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3093360AD7;
	Tue, 22 Dec 2026 18:54:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 577EE352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3CF4B60A7D
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sNO_gyFRrbi4 for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:54:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2F24160A45
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=SAzN2+j2
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2F24160A45
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:10 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4zwxAeQz83fQg4zwxTahi; Tue, 22 Dec 2026 19:54:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965648; bh=xpO5DocsAB71GEFFuH0WQ7LWstHUYJKElGNGaoBYRaU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=SAzN2+j2vAjFy71spODqQJedga6GGMO2vhLm2TKDVOw9X20TpeOdwKNuZuRtSGOnV
 ymxON5GUHttX+C4wUfQlGY4o0x4xEcMJ/d46wwPfgUbBfdAqV3+3lWr32FlDngoghw
 nDkNyoBKvQ0lnMjGZgKwr1lxvBwwqKPZFo20o4ov4iEYLj3Ip6wAThxAJvdKfbyFVy
 HrpFpk+gRwpAJD0ZMaSAtMRhnMg6pOMfOWN4Zg6NbWXcFZSercSsjyAPc6IlLmJx1q
 ZWLVTavMiKX13nu3r9zmfnpHp126tsfnaW/DD7Zv38GyPcXuvKT2Cp5T79MM2I/9Pd
 HTCZX1soAc33A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: wbx@openadk.org
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:54:07 +0100
Message-ID: <179796563091.3605261.7936240370807922194@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <aYM4w48PkfR1ncCd@waldemar-brodkorb.de>
References: <aYM4w48PkfR1ncCd@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBO29v7ViBFtOcHtiWkrLCH1PdEqwLklQEQviHnz8bs3Cv2wSR73YIebgVopTkzzZOkL2izjwTIA2tfolN09q88ppADgu9deR835AFNOtvRMZd+dDE/s
 OqQ3o14wKmHecHCIncuZjQ7k0T038ekGudSVm+B45kGBOPWozVNjvC0jt1niPt4Y4BAjJufsuMotujadEPkjqlSFliCIHXXjf2jO5Xp9lhvTDMJ1F0IMzbgn
 ZAXrZYTxZRdnkXq8tIYJlA==
Subject: Re: [Buildroot] [PATCH v3 3/5] package/python3: add sqlite for host
 build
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Waldemar,

> +	select BR2_PACKAGE_HOST_SQLITE

I could not find a definition of BR2_PACKAGE_HOST_SQLITE. The
host-sqlite make dependency below is sufficient. After rebasing
python3.mk I enabled the option and tested host Python 3.15.3 with
SQLite 3.55.0. An in-memory SELECT 42 returned 42.

> +HOST_PYTHON3_CONF_OPTS += --disable-sqlite

With the option off, host-python3-configure reported an unrecognized
option. The configure patch in package/python3 defines
--disable-sqlite3. Please add the trailing 3 so the disabled case is
explicit.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
