Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A13D606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eiBHMqDd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Crkxgo5q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 486DD80F75;
	Thu, 24 Dec 2026 14:04:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DiTQgT7ErIE4; Thu, 24 Dec 2026 14:04:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 67B0F80F62
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121077;
	b=D/4S/WUF13RP7OcBNBIFQf6ocxV2pGtTH7jG71HjjmGaiWC6c58WhCEDlmd/ATam8Lf8
	 z7jblXwyp/4ywXKIhNXhqkVE9SnNbPjy0s6upaC5Xy06I7CmSG5JwDnyuqkRV/HpCFJe0
	 N8cYcH6zhlkgr2vXjCnTH8faur4dfnaKSHQWWnPnszm40bKMkabvnEFAHtg9bnaJ6a2CN
	 VUvTSww6FVmW1duiSnEhbCto8vTzX/qdZ4KAComi4lzIj+88AnWZF+3Z6EJXMp5lxwu2V
	 6NdqskVDV4FV1D3rYhou/cJvVPG3v3pPKJIKeAk3X/cl9idNrkcSH58lru4Qlxv3xcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121077;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=JQz1ZAraAUo49hAGTX1hpDAq0iU//Z8yzl6vyJsUPtE=;
	b=X9GDVGYbK31+jb5gJmTvLdTHwDSchg8qPcfdPgYvnOQnD18ywxP0LXHsyZJ12koR0bJ7
	 nZZdKsoa6+yhI7OYrEb5Z2EKO5iobEnQXDH3aN7GaOvxTfK0lRjfu28NhmfNtB81GScwk
	 YXebQpDYPuuHf+/7kXtHKJKW9qT5ma1TZhy9IZvQiiVGBaK8KfecMquU6AEx4N+sZXm5m
	 6GOaxZa96/h7to8WbSlzNLYlmWGczDiI7W6fq2x8jlNbWlzM5cgIFi4TuWqVBnIDUNs1r
	 b/Z3mTmGaeCnaoSnCYVmHxpR4W4fcw8SUuwFMVGDpT+VU2SZec7Xt0UIXEwxZAXQjXQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121077;
	bh=JQz1ZAraAUo49hAGTX1hpDAq0iU//Z8yzl6vyJsUPtE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eiBHMqDdtMrcNQf+fbk2R+F6HO2X6qOmemog5uS32UQOdw8wvaOupSQbEgFSgl7bb
	 G0XzFH1JrSiLXM1NiZhOIPQtQZiEvwbP/Q5gQoAr2aWZeGPkmbOaUsGKtBsBN951CY
	 AWuYVNaN013UAnR3a1wRbi2kASRBCKRUZoU2VeoJ3jfI7PJEVKsrjB7ykGtUq3wcpW
	 bDghUrl0Hk6RS3hE7pFOtchbdMalrsorH4gNuqmkexDwJ85VCMastxpaE7vHROe8IL
	 Aq3h5BMeJriLeCNWTtj7neP/jqSm4x2ISLeXY8iTDCi13PO5zAaxGDjARFDsq3uOuD
	 elNZgOfzTt2YA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 67B0F80F62;
	Thu, 24 Dec 2026 14:04:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CCCF375
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BDA9E40A22
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A398sO_0NSS7 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:04:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A398C40689
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Crkxgo5q
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A398C40689
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:34 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjQnxOoxciOfWgjQoxA8ft; Thu, 24 Dec 2026 15:04:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121074; bh=So3sa7VcG4/u/+jn8tLUDkb7E1iC+PzaL3cI0RUghuk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Crkxgo5qilpBRbMG3lCxfxa539cIEPxrwyjqyjBrxXMh8h/SvCT4J+zKEWJLCokhS
 +0KvyNs6nZOPtr/Gqpy1GiuG28rhT3NRpJvMVC+gNf2CdyT2ekzXgT6DISJFn2GBls
 uGIfDU40dItS1fV7NnU6I0EVIg39nPzuQOi18cnKc3q8JKu8nMl8gP81SoNd8/a7U2
 Sjzowa9IiZA+njRjalsjXI3DMx/aFpPwtXHQWtIt66zy1PQ3kZ2D5ttAZnFtz8eM8M
 Vwd1HxYOqwnx+K0wXUn96Roh02WzUFrjlZpOJe1WoH0aG9vBx7oWLQ0iybJrFhsOft
 ssKYLAEgPddQQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Adam Di Carlo <a.p.dicarlo@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20260330144553.2525883-3-a.p.dicarlo@gmail.com>
References: <20260329154709.539516-1-a.p.dicarlo@gmail.com>
 <20260330144553.2525883-1-a.p.dicarlo@gmail.com>
 <20260330144553.2525883-3-a.p.dicarlo@gmail.com>
Message-ID: <179812107427.3799525.13956844699569772636@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:04:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOmMX+vuBopEhZqgBGjn3O3Al8SlBWIFfQj/mRhnf8snsvn9RsZJ55a8L5yGZioV23szpcuH/xG4I469hBUS5ArqQZB/bGstPXLNk6DDvZrr+ZSAJttu
 xBiDjCLr+WkkJjT5af7SOwiQpInMGBMlj1SMUWMVfXtGoqVL9Mr5fw/MElE1jhvvANaSs6y7L7n6vUY8H7WTYqs12sUJhg6t5pbz7CVHOzWn7FGWqpqikii6
 ngSnhq/iT6YwZuEjphHniYgYu6cZTMR0FjM1w0rTrxM=
Subject: Re: [Buildroot] [PATCH v2 2/3] package/gst1-plugins-bad: decouple
 va from drm and separately select them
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

Hi Adam,

> Disabling BR2_PACKAGE_GST1_PLUGINS_BAD_PLUGIN_VA was also disabling
> DRM support, and that in term mostly crippled KMS support.  Both
> should be enabled or disabled separately, with any dependancies

gst1-plugins-bad-configure passed with -Dkms=enabled -Ddrm=enabled
-Dva=disabled with libdrm in the dependencies. In 1.28.9
sys/kms/meson.build does its own libdrm lookup and Buildroot already
adds libdrm for KMS. I would avoid attributing a KMS failure to this
switch without a reproducer. The log can be shortened when applying.

    Set the drm option according to BR2_PACKAGE_LIBDRM independently
    of the VA plugin. This keeps the libdrm dependency and the Meson
    option in sync when VA is disabled.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
