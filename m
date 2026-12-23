Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E6D606A333
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dXU7Tfvj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UiQhFWUQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8AD8E40B1E;
	Wed, 23 Dec 2026 08:55:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A_H5nAFvWwGk; Wed, 23 Dec 2026 08:55:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8AA9440B40
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016157;
	b=ataC4qCV7EeQCXUEYjzsHE6ztiFdIey6c9nCzeaGMU2VcZWT1aI4rUHaPnLDqPQ1bXk2
	 3qCPqVgNQ2VNi0U1gCuAI7rNwePRc8NHFUHKFs9ugeyWxZnht1gfYjyG2A292JqQmWZBe
	 PgR5dJYlQjH/p9VPvnfv8+lvAW+ukTvXE3BrtFKqiqGwDBbWTGXdmqn+W9wcbu2jSG9pw
	 UbgmbSO90dbGCGEvzYhUoytKxYH7I/oMNOvWMIgOBVy0U/w8Z5k0RLYFCEteMhdPLuIws
	 IEtz4a6sGRJ5+SsEAvXjW6DBhTU/F9RkqLtgNHFF/uL7QD8aWCRKO3hkHEAC2KNZogA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016157;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=PbZd8dNYVBSBOlNIB4ygPnChuZ6p26x1ZVH+/MFCM0g=;
	b=Uw9TXO5dGC2hFJk/3lbbs+l0venCulmFPi/zaR0FlYbce8m3nBgB9Kw8+rKICADil3v/
	 CD86xWyDtAV/GUTdiAMCtGO++046dt+Gxs0n/RN1uYYBk0v7LU+6EjpS7xVk88OfRkGXs
	 HT8vnHZpaa2ErCzzzwulnRm852lDzFDGYCKlWiOs69p9o9yFJUsu5jupFN3FhGRtdtdXK
	 mtIv6fDK+Q5YEDGReo7cnhkauWTqhhPLuNJzdq9XbJLkPY/b742MpjRR2iYARWabD8qVI
	 xOABTxLDA2dp7rrHj0NvObPGo6ioR/uFdvkXj9FyWLP1dInBu1OrgengCayZqYfPkIA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016157;
	bh=PbZd8dNYVBSBOlNIB4ygPnChuZ6p26x1ZVH+/MFCM0g=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dXU7TfvjDU/oVeUE9pa2dD0WKS/SHW6zgsbwf1wbuR2IDxFFy+bVoW+tSb0CZ8xKg
	 L2FeQtOpZwbOXb3XdGE5XTUCE5YNZwVljbaX5n3xBIVvs4xTBxobrZ6UAQtV3cGLyw
	 M4TAwtKrF8m7VSVBFsAn+RiDSv5FCb/Ecnzl8gHRJNoSamRzcpCwGcpmgMbli0OCaG
	 JqbegWqslBKr1KhBnjWiWH4kk/IW1ItFQlL16K7EHZeQIi0NlYgtXsjyThOAU9xShM
	 uOdTMcu0Z80ySNr4lFmAtEDmI7Za5gUpRMHqrnaa0lDxif/E3RieERQZ1uHqjVWuTZ
	 7rJL5+ImaczLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8AA9440B40;
	Wed, 23 Dec 2026 08:55:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id ACFB02F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A9287402C3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U-b8naMIsixg for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:55:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D0E26402BE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=UiQhFWUQ
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D0E26402BE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:55:54 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI8Yx4X3f6VShgI8Yxh8QP; Wed, 23 Dec 2026 09:55:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016154; bh=PIKJ6hj74COxCJk8aniEX177RkcsJIPwO0RH8A01x5A=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=UiQhFWUQTgqpOL3gLswIKH1OpbuFDSz6cHJvLkGk+Ik8rlLuRj7iApgK5zO3+dCzD
 LrCzIzICGQNdmjkNFZDCoHGOg0GMytrjo/PEqJr9EgaJmwQ7nU0sjj9UHz+sxs2GAt
 /9OsOBSC66GjR2Re3P5Z++rQ5wVPJtRBnZYlUU4J45jsgClxq9h/wizdFZ9geWgw+w
 P4vpdlOUzjRBaV+xYaWEHJOUzYA/Gx1ikI16Ubswcx70j0Yb93A7t7I4LMiIH/a46X
 R6/UKm+v04nw1ehQeyO9YVyI22F4cOWWfnRmL/zGSgO+yPVmtCvx+DKMpXAv9ld1Il
 HU/h4K8Mj0bUQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: paul.louvel@bootlin.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:55:53 +0100
Message-ID: <179801602264.3730859.12643144147812702630@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260605111256.107837-1-paul.louvel@bootlin.com>
References: <20260605111256.107837-1-paul.louvel@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGhqKv5SpCOeLE+ZE9BM+2NS7zhjJMn/II+x3sExrUivahPTJahay02RBiREPZgfCeazOH0s646Qpyc+1nULGQdX2uB5/GC8UKfrpqSA1ZXAqQibZeco
 wqWDC2TRk08HpZLEIjVp4ps6ySTJVinRcFubMQck00VbtEYp1yCUv/P//JLnzF+7hp54vfE5GwuGNpj0fD0MeVj0to996MUk2oH78sxLl1bCGCa0UExhxMJw
 5CqkLNqKJU2NwujWmE/Vauv+bd3aD9gNpN1ik8PJohE=
Subject: Re: [Buildroot] [PATCH] package/qt5/qt5webkit: fix QMake-generated
 artifacts location and content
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

Hi Paul,

> +	-DKDE_INSTALL_USE_QT_SYS_PATHS=ON \

The patch applied to qt5webkit 5.212.0-alpha4. I checked
ECMGeneratePriFile.cmake and it does use the absolute qt_host_data_dir
for the module directory when this option is enabled.

> +define QT5WEBKIT_INSTALL_TARGET_CMDS
> +	$(TARGET_MAKE_ENV) $(QT5WEBKIT_BUILD_ENV) \
> +		$(BR2_CMAKE) --install $(QT5WEBKIT_BUILDDIR) \
> +		--prefix $(TARGET_DIR)/usr

Both install passes now write to the same absolute host module
directory. Could you check the final .pri files after target
installation with BR2_PER_PACKAGE_DIRECTORIES=y and confirm that a
downstream qmake consumer sees no target or package-private paths? I
checked the patch step and source only. Please also fix the repeated
"install" in the two comments.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
