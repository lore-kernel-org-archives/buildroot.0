Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7604A606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FPs9smC3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YY3COtXY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5489460AA8;
	Tue, 22 Dec 2026 18:54:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LDjaFCOwXcQJ; Tue, 22 Dec 2026 18:54:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E399A60AE4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965677;
	b=hEHismZflJvwc+3cihfiKLYHM5Weiu6oQNzRwpVn9VfUz1U75Y9afcgVj9+/W2GC1AWc
	 vJnGann239bpsSjwo8ZLVUsd3N4YlHaTIpuFDwUkPA67kuuoAhEr1S+6lPBvOXKrgJZ6o
	 f4t85zOiBG7sHYpWg/58qnYdPy2RGwE7bxe9qDj6Dnu7qBtHU3DoVAYmqrQRqurjX38gX
	 Oa/sfH9LBHlaqUv94ncf+cuIDHillsqeUTaSXgLrm94vwUaiz77AZRo9wRyfUJxwoOaOq
	 kGvREy3dHVA32+1sluF5qxJyXIgSlnNYJTCXqQl848ztZOmoNWDbs+L+q52rRUFHU3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965677;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=BmhDf+UbpKfv/SWh0A3OM5oO7Jto+DH5jELu79b4D5A=;
	b=EY/Ah/5TUKaB9//lNlDr9gR4MQFo3kpx9FJ/rBBv3wyg6AvEK4Gj7aCN8PvPPoUNm09B
	 LvD/jtbVkY0V033R8WEZLfCYnaoyR+h3DCusIO55NtA4yk5HWBvQSz+Hllrw1KyPh4dcA
	 rEVrt4innXLSuO1n/ADhQx+rP9UB+t6xsOiG7ck2WZYujH6PeqRdef1w24ILuMfGuSC+f
	 k9gsnn+TDt+36FHlUxBeVRnB/BbknFvrE0gCEFLkIpcKnP3pwz3MrNAcUZ2EuCJAcL2oD
	 GTR9IOkWCcn8ym4kGkUCoE9ET5deQYquo5DdwXKgh82FpIy40VMxfAjtkzD8vaKEOhw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965677;
	bh=BmhDf+UbpKfv/SWh0A3OM5oO7Jto+DH5jELu79b4D5A=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FPs9smC3HeA+zlA+VQ60fdw4Kj8vMAEIKShN8No+fdmgvWToXCsPKvecEpavvQB8T
	 NjJaUVmTizknHehMeCACj9hdseJFXjfusZk0s5q3ATACTYIOj4Sx3vAle8GYIeBS+y
	 GNqme1XBXYX6F8XqZ15I0jR8k2zQI6ZtQIurLSIL3G3jes3OsQomOl/qe4LGSX0m7g
	 cfK+3XuM9xF0uq6PIs/dOYdOkoHmPIBV4OIDZnc02gp2gbA5ntdUDGKxPj0rLfMGQu
	 31JLccLHnRUtxp8sIuqdeRibSRDg4/3czCurJtpElSFvscGlBaj03pdJkQa+AdyB3h
	 jXzWGyqKIqh4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E399A60AE4;
	Tue, 22 Dec 2026 18:54:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F35FD352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E260B40098
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7M5jgr-2wvZz for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:54:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0FEC340198
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=YY3COtXY
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0FEC340198
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:31 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g50HxQnRQW4Wdg50HxeVrP; Tue, 22 Dec 2026 19:54:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965669; bh=6PurLadkw4baxacWS46jim9ymirwX0qoQqT145Zh9UQ=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=YY3COtXYYFZCSxYCx2v60E+HLlzOjveKCi8jj1YLYuaopo0G97y1FGzyXwWZ10qXL
 6VULc2SYxsfFz9xlOzn/U8woT16LRleEqMJFcm4Ofzh6m5Nu/32XFOhaWo5/oSz/gx
 xyokJRgPLwbmaFF33NJQbP6/a1axG2mnpcLnK6TY6aDHY+AgAqFD8Fd3/7Gm0GAqA0
 zH9+oDZjUGawW1b+JloCWOoxKBHAXJk0A4pfsAh+vRcryPDSOdjoUlzFTN0IrSFmbC
 tc5b5zGwBBkl8X5ED0XBJ3u2m4XDKMsGAZVYGeEgRXiPQH0RqSU6wtpgKDw1X9WbJf
 e02nJU6setLJg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: wbx@openadk.org
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:54:29 +0100
Message-ID: <179796563094.3605261.6472321576602250341@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <aYMyFRlGg5cBF9CJ@waldemar-brodkorb.de>
References: <aYMyFRlGg5cBF9CJ@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfH3Gkp91L+S1XSgyJOqC2GrTtGzEEl44Bc7mAURDq8WgHZxkmZUEp9w5GKIxHMBoPnQBGyJeaTIbmSPgh0lPAIMhuKZ4URIZYHABf0T+73vJm7paTE7F
 uB729G37R67QzlAj4CDiNd9Gn8gr2bjTe+GdU0aIaN1Do3UnYoR9kU8+jLYmwV76J8gbYz+WEZWr53RLDSSSe3RmeLL1jgPr9xwFFPnQAgwfVjrKw8kmycTJ
 sad0pmeYO+iepMekfT4Hww==
Subject: Re: [Buildroot] [PATCH v3 5/5] package/thunderbird: new package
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

Hi Waldemar,

> +	select BR2_PACKAGE_DBUS_GLIB

I enabled thunderbird on its own with X.org and Mesa GLX on x86-64
glibc. olddefconfig set BR2_LEGACY=y. Commit 1661298bbe removed
dbus-glib and the remaining symbol is in Config.in.legacy. The build
stops in Makefile.legacy.

> +	dbus-glib \

Please check whether the current ESR still needs dbus-glib and update
both the Kconfig select and the make dependency. The recipe should also
explicitly depend on host-python3 for the Python modules selected in
Config.in. Please add host-rustc as in the Firefox recipe too.

> +Signed-Off-By: Waldemar Brodkorb <wbx@openadk.org>

Please use Signed-off-by here. check-package also flagged the
indentation on the official branding option.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
