Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B78B606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eoxfKbJz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Q8WG2ua0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 236E38096A;
	Sat, 26 Dec 2026 14:06:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wtwg1wLM4Thd; Sat, 26 Dec 2026 14:06:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 478CA80A47
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293997;
	b=eg/yQTcanKWD1hCL8bCUQOpOau3gJK0+gqWeOpxP0sNAKiNLJ0o6coReKq7DGevG0wyk
	 bj0QW+QAPOgqKLDJoyUyrqS+gsvI/nVcBcFPfSi6RuuYnaA6UgBAZUUDmFKmeeUEmxd+o
	 94K0igsKmdYhxXxSFkOuRp/1CBV9hY+xFCJsVNZ32I/wDdLKlIzKb3MslFnD4X2iG9iYZ
	 npgXTJtE8frPUv0YaF/O/UwyVIqwtmUCVNFhnnW8JGgftib5lf72XLqY4FXOqE7k2VjQk
	 uyZmMzqO7nFKM7OYsTyna2tKDgdrdPuKBSu1O5wKRnSP6YwYtsHVHPUBZVVVW3aCdpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293997;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=GNDAV16/5VkMw1rzxxYZVXgvB6ZUkqv0b//CAJsLIv8=;
	b=ZDhirjaUQmorX8oAz3VUtz6tDa2OmkQD3SwyftjKvmjfzcoDmn0EV+cy5dTri7EMk92P
	 tWmOJ3kBG0WrFcf+YTWuw7l3b6vAi8Kg9Jvrr+XbXzYguQq7UZtz1NRSDTTurhkumLnPW
	 N6UgnAdfGgHT1T2U5cJhJp7zhXGVv9E4gPII/tc3k2hE2dyffcbt5GNXRRtPTGNE3MMuV
	 Y0L844e7kdKuYO7GGtqarD3KV8RwEdneMivJm0bjEg1JiQuEMhr3nICfxY7T0gyxX4Yz+
	 jUltVBPtlcCUB8Bk+Jg7jjksWMBDzx3OA9S1NizMQeXjwMvvJkKZWXg7wcI7NQIu+aQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293997;
	bh=GNDAV16/5VkMw1rzxxYZVXgvB6ZUkqv0b//CAJsLIv8=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eoxfKbJzGjbcAOZJxferIW5bhF3slEvzPZbK35e9ucOjpwm7XJ42gPO++wDcW/y9/
	 wQPsp8i2QJ34JgrDjrSrAXoFEeS2GZ8N17YsU9VkYD0x3a8upr6JN8eyK3oBQCfUjI
	 N85S8OTa9KV14McAEr4DXu6cvoDL7wm3S1x0ponNFW9HfN1bcpvoX1L0q7jnikc0Bk
	 DhcB4syZggGuguoNYL25tcTBhZCMODYJQyyDcnpnS84QonSvChBY90zBGORrBT9FKv
	 FK74rSTJrY2bntL/xb6SVXiI79LPZde5XZgC6ebddmACB1qpX6a+ie0cl9Kscj0EYd
	 ZbreI0np4ih9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 478CA80A47;
	Sat, 26 Dec 2026 14:06:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AFDF42A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9539D40A93
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id grPL7jCsgz-T for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:06:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4D04F40713
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Q8WG2ua0
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4D04F40713
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:32 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSPkx7WkVct6mhSPnxIJXn; Sat, 26 Dec 2026 15:06:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293991; bh=PN6NrR08zQhe6Feb4cTiJa9qOcSVRiQ5odFHflgbJ2Q=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Q8WG2ua0jDVy1v46f46agqPQHO6TbmHWq9UGgMZBu/DmMrAuPW7SQoeesC9fUqIzL
 3A6DOUp78Bd8ErLlIsNaAz09dQWHtmyIInDUZtuJI6fAMsrGExKvOPlzsldTTrwj0s
 qMj0idWJYK3O7v9lmZ7+AKM+XDFVhFcNgmNElC+wXcbh9kanV5xL8WM5xCFDGmgR30
 Fs9ZilrVbLc/xa86GjBlbipC/XaPUXVRf+zA4ptA7rSzaA+J3pZqePFQwzFPEO2RIz
 t/MKNAW2sHjNAvyf1bIcWfOrseCgOVz3rmExaeENYtjH7ZqiCqeME1E799wSnFgnVv
 z8P2gv8kx73gw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: florian.fainelli@broadcom.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261028213744.511429-13-florian.fainelli@broadcom.com>
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-13-florian.fainelli@broadcom.com>
Date: Sat, 26 Dec 2026 15:06:31 +0100
Message-ID: <179829399189.3112765.3756580435547567713@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJvD1ZSny3QKH7rsfQs1OuUW+ljdjVPNzlFAWc+9vy2VdxIH61kgrhoxVSblhpaYCiJr6fzdYAYcq8zDL9ev/dhJoxNvLCC7SIel53g1iMsBaVm2+m8r
 GF5ImlXJ3qUQ71hY7boWWyFU7PXDm5jmL6puslycYd/xUVBiXPfLPbroeWwDPJdx18jazFHYSZF9NFFZLhSOnL0vFH/DjGXtZkCsaVFz4UZjKABrj4FR7Eba
 h5EfLSkHqQxeYbxSdMe0gcCHF4E6pJqu/NdVvL466DHF/ZvD838IY0LVBIzWYRUp
Subject: Re: [Buildroot] [PATCH v2 12/23] lua: rework post-patch hook usage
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

Hi Florian,

> +HOST_LUA_POST_INSTALL_HOOKS += HOST_LUA_LUACONF

Master has moved from Lua 5.3 to 5.5. I dropped the 5.3 hunk and carried
the LUA_ROOT guard over to 5.5.1. With BR2_PACKAGE_LUA_32BITS enabled
the target interpreter reported math.maxinteger = 2147483647 and the
staging header defined LUA_32BITS. The host interpreter searched the
host prefix and the target searched /usr. Please include the 5.5.1
root-path patch in the rebase. The target result was unchanged after
lua-rebuild.

On 11/23 (omniorb: avoid target-only patch hook)

> +	echo "EmbeddedSystemWithApps=1" >> $(@D)/mk/beforeauto.mk

I applied the patch to both omniORB 4.3.4 trees and evaluated
src/dir.mk. With CrossCompiling and EmbeddedSystem I got just lib.
Adding EmbeddedSystemWithApps gave lib, appl and services. The native
case still included tool. I checked the directory selection only.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
