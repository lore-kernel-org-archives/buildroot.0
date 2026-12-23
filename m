Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C83606A337
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PUi8MwNM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=n/xQFqrb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3E57540B59;
	Wed, 23 Dec 2026 11:10:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bACHZkDb70iJ; Wed, 23 Dec 2026 11:10:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 27EB840B2D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024252;
	b=CIYhKAyZPTJ95j/3O77UJQEXPySffQPwbvErIEvQ0JfYl3xQVJ2z6jbAtt79QGBwaxrZ
	 5oxqBwKXOi0EzWz92s6iKrhrFa5XwM3o/P7IFeKKr63iJAdle4CT8ZJ6kuBrDo92txnzA
	 tvSdIo3tJpSnEiuyaanFR4sYwm4kYmMfEjTYtYp0F16tXJtW3iPbYkEmvDleNxrN4Yvon
	 ySXIn9CF5kmwUXLuiQ8CnKKdy6EPq8ievGUq+wGsJ6Nssa8o1P0S8al9Kz+fbnlH8Ei/N
	 fy/shrG1X7sS2b3sB3oAidsXOIxHUrPfGrtCFm4/wd80+Qe8tIXWCfydOXDRwerlcuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024252;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=TqLKonUjw/0QkGvhYNb8EiBKZy6mC7slJSPGDD/AyhU=;
	b=owvC2/hAci07iYKHf79ugWM/mVyFMAZn0tYLINjhH9j8gp1AaBAbliZJHKFaYVA18vsf
	 u2B0/ZehBrcnx04ydbgqvdVCwzFPCQAB/FiKA7UrNEA3HPN+1mR1xAHlskZwS3TJ7PMuw
	 XurceQliINpmTZlWlxUIltLLxctgCutrtZ5PTEMJQCL+D+ODBHOf4bdkXc/bv9fAw3m97
	 3h9faK6evY/ddD+1Or6jUUH43K8egICmm6sVXd2MrM8IgoTIw7X4KK+YyRqL7aPH9RZtZ
	 /jnBuwc7IScoigm8K8o1h1TVz248qkC8MiKl2zA5YLdbUxn8AyCPD6mKguiKOyisWcQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024252;
	bh=TqLKonUjw/0QkGvhYNb8EiBKZy6mC7slJSPGDD/AyhU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PUi8MwNMKH0Kiof0p/EpWrNNgzmhXMflPhyhbCbYAE/V4VuArTs++nSaB4jvbpuMa
	 kwXkAV3OkppHeKt1Mbix4m3IGWzYuNFcIyof/uRZWnFOs+qPwpcRiEfxKhme842XSt
	 BQymidMFo1SE/yDTrsWcf02uwB5cxtPq17KNOMzZzxTTB5E24c3l9AyLAMIGpn4XwP
	 RGWebzk7zoWLuw9RLdKYuiqfgwqQ5JcahBaycKY1r4siw+hX12fSvf+gXz4ASjRcD6
	 /ZLKeulxS8PF/Le+KuXjOTx56ohe/bs+Qkpv/jpeiQrREW4YI99u3G+2wDAK3eKm4n
	 wUclV/IO8kJ+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 27EB840B2D;
	Wed, 23 Dec 2026 11:10:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C7EE975
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B9D5F80EBC
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1gu94MJpcNE1 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:10:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C0DEE80AF1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=n/xQFqrb
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C0DEE80AF1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:46 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKF4x6GUj6VShgKF4xiMSO; Wed, 23 Dec 2026 12:10:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024246; bh=E8P/p560F7+T/z/7r95nRWHxgnD3o0c9EJHRE7zBL9M=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=n/xQFqrbKjxJg5xeM9hGLW+so2CBt2dnt7NVTjmFQewrNW5kzFfvhen70yZWF3eIv
 gQoN8hSDICqBzks3KEPVz5NTuX6Xxsoc0vLLDy4NeQ1EIPFVP85UERaMUPL7r90Cq5
 2FqSnF17aju7bToT20vUqzMMMxoGkPN0chnuLjqfsz5Ll/t51Iwri4OQhEz+yPeVsy
 Le738o3ix6kWnhA3eorx0siUW9ruu6NwRhFjPCdthIgiaRi6UCKdqbAs/eSZ5G+Acz
 JD/P3DFtlQzNDwwmoV43VhfQ9mUbqSKNjKL5TP0OtB1Xz+JyXdYHlgGhR7jQzeRVNd
 Vb41bPSxPtCQw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org,
	Fabrice Fontaine <fontaine.fabrice@gmail.com>
Date: Wed, 23 Dec 2026 12:10:45 +0100
Message-ID: <20261223111045.1770688-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260628172821.2992122-1-bernd@kuhls.net>
References: <20260628172821.2992122-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNVAhC9+zTamo6cp2vy8cI4ln8ZUhCqxWTQ58I+uysFLEr/+M3Hp4yIzUy5lSdD1jFNSV+6+9n8oY95Sq7/n+iX+srQMlcgvPaNej/XJgeSCSaGkFxmA
 spygrR39nPywZiL+Vx7qx/G6tapsyqHbdKPAlWmcRIzogmn3IkooMidb69Cou/qj66VtMSy9sO04XZO9q3G6x9LeYuYIOl5V+YbQ2SvERwFLpcO24QUkvYDD
 wxWUi3wbknh57C4MgHr8ED21Zj8mma+Fr8Hb8W/lBUsz59PlIVqY49MD5uo+GHJV
Subject: Re: [Buildroot] [PATCH 1/1] package/gerbera: prefer libnpupnp over
 libupnp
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bernd,

> +	select BR2_PACKAGE_LIBNPUPNP if !BR2_PACKAGE_LIBUPNP

With Gerbera enabled on x86-64 musl, gerbera-show-depends lists
libnpupnp. This matches the existing WITH_NPUPNP branch in gerbera.mk
and leaves an explicit libupnp selection alone. I did not exercise the
multi-address case at runtime.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
