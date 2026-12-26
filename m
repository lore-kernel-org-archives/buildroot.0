Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C896606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PZQe1Tzh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ibgxSHWB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5B31D6066F;
	Sat, 26 Dec 2026 15:46:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y25xOKmDl-qm; Sat, 26 Dec 2026 15:46:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 98ADB60628
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798300011;
	b=prWLTvvzD/S1qEewf4jJTb8iblI6Fi2mnakEmDw9kwe+MKtNppfGb5rQtrd/AUKPjzCI
	 ap+dqiPigBa0DCpLGGarRm8paoykSVtLKKspHt+Ed6XL76NHqheck6p+yqM4bSyzSjLCv
	 8kfqS9nJ1hNrftDwWB8SSlUSrxHX3XVlitUEzDEbTKLjF4ItCGXv86kaR+IkcFDA8rnVE
	 3qnP1NgrcgHpE400HU4cDhg4sAKtMMMHJGa8cxqWI0ga78hVhV95MeHcQRGbXDwNnyVgO
	 GFz8e3rKrNuG64f9baKKWTjf1+FAjNhp9mQ84PXjLt32x/CCNKrq1jVY5ssLsQCCNCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798300011;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Pn0eYJfxC4zGezPlOORtcBZUBDGbI4mke2lf5s4JL7Y=;
	b=fhMnvROhmmeHE7UO+7O4tY+mCe+u0QL/6IAKXwiT4Lhgorlc4DcWTcJ+KKfkqpv+RAuy
	 pgZ+iIkcZCOuXA7V68Nh0VMH8DlUAZniqpr+cTo/QnRxeIw2didvPyyd8S006x1pUe80R
	 xLbEc3nmo3n0s7ZVhQphF6v/sIN6b5sfY0HNsJRHrlocppp5rlL8uwKEVX3h3ChIwudOW
	 iaN0FTsTkwHGuP8YBHWPiH0r19+oGqzQflRrUXqQXKVplqOCJvAWjYCxHIGBrIqk6OoYH
	 pGTkPlwyGlp8DnmOPoLqM83UXDBXlseblM1C3ECOqkq60zRRmavOe3EJ+CjV4Vwr0zg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ibgxSHWB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798300011;
	bh=Pn0eYJfxC4zGezPlOORtcBZUBDGbI4mke2lf5s4JL7Y=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PZQe1Tzh4uivy/5VTfoqe789gF01FHp4zDzpLlxf4oypaay41HZhB88YGbiu0DcGm
	 qiOia/LRhZv6lxQhIw2P2zzARTGFO4sfK924yx9yFQN+lhwMmcjMA38ajpM30eY5Af
	 YRiwXBW3TD/kPtt+mXDlEr0AU5VuKgKeRyzM7Ibf8WG4THp/UmT1a/4+CO6U10fOkd
	 FaFamE89ze4wbR4EJQ4zfAkDsSCHtUMA9J38xjfG9vVwZK8QGsF/8kgOMZd6Mk4SZK
	 64ErL4WsV7DtRlFFtPAQ6mQWTPf+vcyZ0XViYxsofujRNGfbS3JmaNtbSx6L9CYodP
	 46fkRyIX3H4Mg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 98ADB60628;
	Sat, 26 Dec 2026 15:46:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6DCD775
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 53C296066B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0icPWwV8EqLO for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:46:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5D8B3605F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ibgxSHWB
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5D8B3605F3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:45 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTyix8DJlct6mhTylxIa6G; Sat, 26 Dec 2026 16:46:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798300004; bh=62+iJmwhhOz4pOWouFnsOYt15apFG33L9RNJC2YTNGc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ibgxSHWB4HpbmAn7aYWSoUEuqPpVtaiSUC7LjqmthGP81vgBNGxMKckoK+gh0YIqN
 ClLOUHJlgjksC0gPoN7Ht0tzD12FiWPWoQRbwa0sSVaSbnovAQRJUHtPDboLyiaBMC
 x5mxIuxEuQqUK3ySkyhRoDsqXirVeOBsmHu+DcTmgUFo6EpynH3VdgkGAzBr/vHTvp
 roFlHAGYVvTm+GcvNQhcQyRgoMOy3L5EGRvXItqrwMK9ENr3kt8tLXM6VhUC+l07Vs
 CZHVo4xPovY94tRAXfD2PhwuRu9QH8qHhuFmFcMf9x81KBIKbvifOIBMrkBLDZwzPU
 hG1iAbJj+s5dQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org, ju.o@free.fr, thomas.petazzoni@bootlin.com,
 james.hilliard1@gmail.com, fiona.klute@gmx.de
In-Reply-To: <20261119095629.1990220-2-angelo.compagnucci@gmail.com>
References: <20261031143617.445438-1-angelo.compagnucci@gmail.com>
 <20261119095629.1990220-1-angelo.compagnucci@gmail.com>
 <20261119095629.1990220-2-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 16:46:43 +0100
Message-ID: <179830000396.3125045.12396092043409754361@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCMFoSt+fj7+h4YfodKqpGsPGRt79/0Wm7ZOn7VsT3A0a16r6irErHGLgCOGIJKPM8LXiEIEgqUUBHlRoxT+n+RQuL5yyfvGnHNZuuXQ4ICTvNA6+Coa
 cmv5sIgIkho7hs1b53IKT3wzN4PB0TPPVSEdxPMveTOy8X0hlDzpsi78XM7pkVv81OTxL1clRUAXGEKXdtCCOJeD5a7Xj19duhqsRP9sstXWrHS1C1Et3reO
 OrvmxXyUXK4AW27Z54m0IIcEhdwC9uQHMzcVQeAZOuNbhVHkolm8ym5cIxFaYTMCQPuMY3GkT4uGzcInHEQ96en/BAZz64o917+DbTHrFsKNJj7+mTRL26sI
 qxA3MaUgLQ591nzkEfQBsu1C4RA4/4BTpiy4CB9HIPiYLnaHDmfsSf3nbfvp/tV9i7kEbRrT
Subject: Re: [Buildroot] [PATCH v3 2/6] package/python-rocket3: new package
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

Hi Angelo,

> +	select BR2_PACKAGE_PYTHON3_SSL # runtime

I see why we need both host and target rocket3. The password hook
imports gluon on the host. With the admin application disabled that hook
goes away. Did you check that the target can still start without
host-python-rocket3 in a clean build?

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
