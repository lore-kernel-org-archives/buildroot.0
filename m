Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12285606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 17:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=itq3h6bT;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeUD9d1c
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DDD7360AFC;
	Thu, 10 Dec 2026 17:05:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4NhBLrSc2p53; Thu, 10 Dec 2026 17:05:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8BDC960B13
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796922355;
	b=RHlCdEIt+H5NvTKEGoxs9v05svgsbgd3RUUJ8husFncnLy3ctIzQ2EQBxAfe8RTfvHrR
	 5nb0iKZ+zUuK84lT+NewOQGjM8q/dSFEPLFH06AH6EQzcT75XWHTEfloGApCUPip/dWgw
	 36YOfvorqFt9ipvmI7bsIbgqNh7rN5a1xZ967bqXYpdmwxOrgJbL7EMR7bOayyimMimaa
	 TMI0mk2dyzvPKXHiQuJEmBoFB5rnU9s2lfdT9wfHu0wYuHf4xwRiD5wb3EjI+1ooZp9to
	 +F1LveyOmv79vT7SlodV6zdqTQ3HDYq4CGU5y4gQgElyV9ivsi0HGYdfq3NkYaSYgtg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796922355;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=sOSoYRK1Gt2dPtIj0ifJFqAlDIcpnzZDbgteCnKsbJY=;
	b=m7Yuxsm3aQ11/GslcxHabRAU4MN8yPLL3jiUZsNgzKZ4nte8P98/R6eiVspA+jz/M92t
	 htivjgYRVgok4lOjl490nA7mhtTYCF3B0x3/3c0oC+ymglldLbnjbSKZsPH0//74xEr09
	 +VLCOJGdFbMmVoZ7GKukyVrzUX/x/fq5D8/4T0wV7O8dabAEx31IasyPV6ivt4+arLMWE
	 OzJL1j6iD6EOB/VUdumt0EyVuZVc4Wbg7n2RGsuFaZ1CFDlDnHMZ93rWjWMEY/QB1ktRy
	 maS96a6AOIi8SMDvxHlR2QmmzqhBVavXeFvTam2cXPpKkcxJ9MVGx83lR8cKh/sAbiA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796922355;
	bh=sOSoYRK1Gt2dPtIj0ifJFqAlDIcpnzZDbgteCnKsbJY=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=itq3h6bTkle86tF47rHuhgkXDcoOHlCpf1r3n3FvU8q1O2V6PZsAiTZiaSLH8xYPg
	 lufUsZJNmjsO7PLKAwNbfWgxmn8tHPcpbdzC0sB7ALCy049N8tPNX4uBmhdVEgZGli
	 Ag/G3Cc8rp/oFc45atQwljo8hJxz9QokZ9R5VbR2wVsnVNIw1L07/4K8qW7bvXPRyd
	 bZB+ixcSs3svOZI83wvpurM/3lXNTQNcd/t3v3jBBy8lrcwkzlX+jvG4yAumBgkIjb
	 rt5ltYZASHtRrH3Ise0ts/j03CjunHUQB4Ln6bLmHMfMCtCH4kj14+QGTbCcXmVRLR
	 2gf8mQyj5/aZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8BDC960B13;
	Thu, 10 Dec 2026 17:05:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7EBFC478
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:05:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7039281FCE
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:05:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Aa-KkIyPDQHf for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 17:05:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 280D481ED7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2a; helo=mail-oo1-xc2a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=aeUD9d1c
Received: from mail-oo1-xc2a.google.com (mail-oo1-xc2a.google.com
 [IPv6:2607:f8b0:4864:20::c2a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 280D481ED7
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:05:51 +0000 (UTC)
Received: by mail-oo1-xc2a.google.com with SMTP id
 006d021491bc7-71c3e90bf4cso42216eaf.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796922350; x=1797527150; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=H/3AYpxQZshl0QAJn6CB2VHQCRrUU4HnFq3FXp0KQo8=;
 b=aeUD9d1caQjzrOJRpEtm4P83b9Oulisqr7qtMmiZJsW6GTzDrOX4cZLqgs63ULgSQ6
 kkctnQV2Gr19OBTnWDM5g+UBEq6Gcl2Nj98LS8hrlQRZgomK6VapH0dd2tVEbn5UO1FX
 XE/sWfN9phfwvle50n7nSwPZOhWgJ5NccwpUAUnVLHRcB2ltEqNcnZEI7/JvjX90BCKW
 R8eJHjX5Psl8eNSZcd/v9wnpc8/42yJph8qGFrDd3OJBpOoxbZX+L5LaJ6h78eBfNNuH
 I0zi5uTsvUOVjj0lMEc1ZoFn7N+bkAssBjGxO5ts4t1qquysKSo4o4pNNQ84OE1BbAe/
 O0Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796922350; x=1797527150;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H/3AYpxQZshl0QAJn6CB2VHQCRrUU4HnFq3FXp0KQo8=;
 b=z6pwY+IOQIxefvN3yDAn9XIiuAn8MU1Ry6XlT7njjnKhcsGlHAlg9+LsJFOJxAo/nL
 kVLg88ZWql1Ltin8h7x2xwZafMn76Sdzysd+Lb8+0feqQP6eerZbQ7CxUHkymgktUl9f
 VBawSRBlRhQks2ksksTKm/9pHYqACF1izh3LSvn8sATZ6Q/BYBp+pSfJq9qwqNmJhiAs
 5nKKLCdsluRdZyLAk3kw2ZirNX8JhaYKoEESbDYKxJ4f2vdmXv3h/XryJzEYZr6npLUY
 gddgKMSXFZ3YAwsMvpobmxbfXpx7he/c1rcWRISpm4RizjFgfor43SCv1sOrz2d4hjlj
 G1uQ==
X-Gm-Message-State: APuU4Z+LoH+QiEWnfPJowI6x/KDmuPuaSB/84AcqQTa32/cit0wumSIQ
 jkmFEtLqTdCNHc61bQQOsCiyq6J6iL7Wbw1hzxUqlp++TE7sY/6rHwexK8PlkJWj
X-Gm-Gg: AZFdTZe8CIQOsg5Pl3O58sURdm5g4X2nhDQNURKIk9ZHdytlFX2NfFAaC1xvr6P2f9/
 XOWUXax8/Eil58z/PQCtTC48HTv2tcn/kHKzaLLEEsCVmOZn7N1fQdsjlha1256hwFALsQBKo5n
 UOavIKssZM6ZBUclIE3x8JR4Mw/LNNOz9ldoZGLwCb+STA4cGOLRizV9VBwms0nwLeEVZOkt9P/
 iIZBjLMOjlrjx6YW8EgRZ0jO3Z1tymppRYSXXIbiWNEYuH31mwvQeuN1bzcfijh9Uuls1W5W1Ri
 LT6Z4RA3ZhH8vHht4pWuydK8s7Wlrq4dIqXsBkIyeHotLBOWkXLMT9BvxVZ9DxX0SlOagWNMKxQ
 vqNcRYjF19oSipw9Fr3aj2o3jjA7gYdzL/8dA4PEGDY6VjsrD3D2F7oTIKxLm9qftKVqZZoB21A
 l/8DaxYOCcU+i41IbLAMOcD+NDR8NwgV1SY+P8xuPheK8TzwJV2lnGkLx8bbWFUigKe2TXBVJc1
 Y8dPcc/V3l1a5qg+qxkaooRc9H3uIDcT+L7TDceWBCOQyeazHzIDbAZPBB6s+dn9TCD0t0PX/xR
 +l/rbHzMAv0W3/0WVxWuH0UTZp1ndhI/tKMhf1mHqZDsudfanDD4eUgYINohVsuYDv2Xw7mzvaG
 hZlqqEwr7BGZd8ocz4Em/ENu+T1vzQWdtvuP7WZbVOFVSvVC2ZdVP8wQ2pBhFM0byDS+FAH+5eL
 /0SsDy7+Fb0XuRD7uJNtYtR/9OOzVMRWN2IN4czsPiYHY0vqPlHU9gVzpl323Jd/4Ax38kWFhW5
 +9EYyv/ZwRxH0ekVJ4IV/sS
X-Received: by 2002:a05:6820:c2cf:10b0:71a:f2a0:a9c5 with SMTP id
 006d021491bc7-71c29b8a287mr3654013eaf.23.1796922348913; 
 Thu, 10 Dec 2026 09:05:48 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c4aeba0c5sm116403eaf.1.2026.12.10.09.05.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 09:05:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Francois Perrad <francois.perrad.86@gmail.com>
Date: Thu, 10 Dec 2026 10:05:45 -0700
Message-ID: <20261210170547.2547279-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/lua: link liblua.so against libm and
 libdl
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The shared library uses math functions but does not link against libm.
When libinput loads Lua, glibc can resolve a math IFUNC before libm is
relocated. On x86_64 with Lua 5.4.9, libinput-list-devices --help then
segfaults at startup with a diagnostic for the IFUNC symbol ceil.

Link liblua.so with -lm and -ldl. The latter is needed for dlopen on
systems where it is provided by a separate library. Do not use $(LIBS)
here: it can also contain line-editing libraries used only by the lua
interpreter.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes v1 -> v2:
  - Rebase the Lua 5.4 change onto 5.4.9.
  - Link only libm and libdl to avoid pulling line-editing libraries
    into liblua.so (Giulio Benetti).

This is based on master, which still includes Lua 5.3. The pending
Lua 5.5 series needs the same change in its 5.5.1 shared-library rule.
---
 package/lua/5.1.5/0002-shared-libs-for-lua.patch | 2 +-
 package/lua/5.3.6/0002-shared-libs-for-lua.patch | 2 +-
 package/lua/5.4.9/0002-shared-libs-for-lua.patch | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/lua/5.1.5/0002-shared-libs-for-lua.patch b/package/lua/5.1.5/0002-shared-libs-for-lua.patch
index 5ae0756c4c..3bbc6df5c8 100644
--- a/package/lua/5.1.5/0002-shared-libs-for-lua.patch
+++ b/package/lua/5.1.5/0002-shared-libs-for-lua.patch
@@ -64,7 +64,7 @@ Index: b/src/Makefile
  	$(RANLIB) $@
  
 +$(LUA_SO): $(CORE_O) $(LIB_O)
-+	$(CC) -o $@.$(PKG_VERSION) -shared -Wl,-soname="$@.$(PKG_VERSION)" $?
++	$(CC) -o $@.$(PKG_VERSION) -shared -Wl,-soname="$@.$(PKG_VERSION)" $? -lm -ldl
 +	ln -fs $@.$(PKG_VERSION) $@
 +
 +ifneq (dynamic,$(BUILDMODE))
diff --git a/package/lua/5.3.6/0002-shared-libs-for-lua.patch b/package/lua/5.3.6/0002-shared-libs-for-lua.patch
index 0821007474..1983d21237 100644
--- a/package/lua/5.3.6/0002-shared-libs-for-lua.patch
+++ b/package/lua/5.3.6/0002-shared-libs-for-lua.patch
@@ -64,7 +64,7 @@ Index: b/src/Makefile
  	$(RANLIB) $@
  
 +$(LUA_SO): $(CORE_O) $(LIB_O)
-+	$(CC) -o $@.$(PKG_VERSION) -shared -Wl,-soname="$@.$(PKG_VERSION)" $?
++	$(CC) -o $@.$(PKG_VERSION) -shared -Wl,-soname="$@.$(PKG_VERSION)" $? -lm -ldl
 +	ln -fs $@.$(PKG_VERSION) $@
 +
 +ifneq (dynamic,$(BUILDMODE))
diff --git a/package/lua/5.4.9/0002-shared-libs-for-lua.patch b/package/lua/5.4.9/0002-shared-libs-for-lua.patch
index 6115960956..9913677c3a 100644
--- a/package/lua/5.4.9/0002-shared-libs-for-lua.patch
+++ b/package/lua/5.4.9/0002-shared-libs-for-lua.patch
@@ -64,7 +64,7 @@ Index: b/src/Makefile
  	$(RANLIB) $@
  
 +$(LUA_SO): $(CORE_O) $(LIB_O)
-+	$(CC) -o $@.$(PKG_VERSION) -shared -Wl,-soname="$@.$(PKG_VERSION)" $?
++	$(CC) -o $@.$(PKG_VERSION) -shared -Wl,-soname="$@.$(PKG_VERSION)" $? -lm -ldl
 +	ln -fs $@.$(PKG_VERSION) $@
 +
 +ifneq (dynamic,$(BUILDMODE))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
